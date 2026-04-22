-- OBJECTIVE: Quantify the 'Physical AI' premium vs 'Legacy Hull' drag
-- DATA SYNC: S&P 500 @ 7126.83 | Target @ 7172.23

CREATE OR REPLACE PROCEDURE STARGATE_V15.SYNC_ROTATION_SIGNAL AS
    v_sp500_target CONSTANT NUMBER := 7172.23;
    v_sp500_actual CONSTANT NUMBER := 7126.83; -- Live Spot 2026-04-22
    v_rotation_status VARCHAR2(50);
BEGIN
    IF v_sp500_actual < v_sp500_target THEN
        -- Signals acceleration toward Korean/Autonomous cluster
        v_rotation_status := 'DECOUPLE_CONFIRMED';
    ELSE
        -- Signals reclaim of USD-denominated industrial base
        v_rotation_status := 'TARGET_RECLAIMED';
    END IF;

    DBMS_OUTPUT.PUT_LINE('--- MISSION STATUS: PENTAGON_ROTATION ---');
    DBMS_OUTPUT.PUT_LINE('CURRENT_SPOT: ' || v_sp500_actual);
    DBMS_OUTPUT.PUT_LINE('TARGET_RECLAIM: ' || v_sp500_target);
    DBMS_OUTPUT.PUT_LINE('SIGNAL_STATUS: ' || v_rotation_status);
    DBMS_OUTPUT.PUT_LINE('GAP_TO_TARGET: ' || (v_sp500_target - v_sp500_actual));
END;
/
