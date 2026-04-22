-- OBJECTIVE: Model the FY2027 $1.5T 'Arsenal of Freedom' impact
-- SESSION: 2026-04-22 | STATUS: BUDGET_LIVE

CREATE OR REPLACE FUNCTION STARGATE_V15.GET_SURGE_MULTIPLIER(
    p_current_funding NUMBER,
    p_sector VARCHAR2
) RETURN NUMBER IS
    v_multiplier NUMBER := 1.0;
BEGIN
    -- DAWG (Defense Autonomous Warfare Group) receives the priority 42% lift
    IF p_sector = 'AUTONOMOUS' THEN
        v_multiplier := 1.42;
    ELSIF p_sector = 'NUCLEAR_TRIAD' THEN
        v_multiplier := 1.15; -- Ref: $71.4B Triad Modernization
    END IF;
    
    RETURN p_current_funding * v_multiplier;
END;
/

-- Execution: Syncing Hanwha (Autonomous) vs LMT (Triad)
SELECT 
    '012450.KS' AS TICKER,
    'Hanwha Aero' AS ENTITY,
    STARGATE_V15.GET_SURGE_MULTIPLIER(53600, 'AUTONOMOUS') AS PROJECTED_DAWG_CAPTURE_M
FROM DUAL
UNION ALL
SELECT 
    'LMT' AS TICKER,
    'Lockheed Martin' AS ENTITY,
    STARGATE_V15.GET_SURGE_MULTIPLIER(71400, 'NUCLEAR_TRIAD') AS PROJECTED_TRIAD_CAPTURE_M
FROM DUAL;
