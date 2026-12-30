*> One invalid input for each function (all inputs NaN, then a valid mode key where one is needed):
*> the call gives an error status, the argument name is not empty, and the process goes on.
*> Also the rules of spec/uncertainty.md for one function: the value, the standard deviation, the correlation.
IDENTIFICATION DIVISION.
PROGRAM-ID. RMBINVAL.
DATA DIVISION.
WORKING-STORAGE SECTION.
COPY RMBCALL.
COPY RMBCONST.
COPY RMBLIST.
01 NAN-BITS BINARY-DOUBLE UNSIGNED VALUE 9221120237041090560.
01 NAN-VALUE REDEFINES NAN-BITS COMP-2.
01 WS-N PIC 9(4) COMP-5.
01 WS-I PIC 9 COMP-5.
01 WS-CHECKED PIC 9(4) VALUE 0.
01 WS-FAILED PIC 9(4) VALUE 0.
01 WS-PLAIN-VALUE COMP-2.
01 WS-DIFF COMP-2.
01 ARG-VIEW PIC X(64) BASED.
01 WS-ARG PIC X(64).
PROCEDURE DIVISION.
MAIN-PARA.
    CALL "rm_blackhole_settings_default" USING BY REFERENCE RMB-SETTINGS BY REFERENCE RMB-DETAIL
        RETURNING RMB-STATUS
    IF RMB-STATUS NOT = 0 OR RMB-LIST-COUNT = 0
        DISPLAY "invalid: setup failed"
        MOVE 1 TO RETURN-CODE
        STOP RUN
    END-IF
    PERFORM VARYING WS-N FROM 1 BY 1 UNTIL WS-N > RMB-LIST-COUNT
        PERFORM CHECK-FUNCTION
    END-PERFORM
    PERFORM CHECK-UNCERTAIN
    DISPLAY "invalid: checked " WS-CHECKED " failed " WS-FAILED
    IF WS-FAILED > 0 OR WS-CHECKED = 0
        DISPLAY "invalid: FAILED"
        MOVE 1 TO RETURN-CODE
    ELSE
        DISPLAY "invalid: passed"
    END-IF
    STOP RUN.

CHECK-FUNCTION.
    MOVE RMB-E-NAME(WS-N) TO RMB-FN-NAME
    PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 8
        MOVE NAN-VALUE TO RMB-X(WS-I)
        MOVE 0 TO RMB-SD(WS-I)
    END-PERFORM
    PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 4
        MOVE NAN-VALUE TO RMB-BV1(WS-I) RMB-BV2(WS-I) RMB-BV3(WS-I) RMB-BV4(WS-I)
    END-PERFORM
    MOVE "berti06_l2_m2_n0" TO RMB-MODE-KEY
    MOVE 16 TO RMB-MODE-LEN
    MOVE 4 TO RMB-LEN
    MOVE 1 TO RMB-FORM
    PERFORM CALL-AND-CHECK
    IF RMB-E-U(WS-N) = 1
        MOVE 3 TO RMB-FORM
        PERFORM CALL-AND-CHECK
    END-IF.

CALL-AND-CHECK.
    MOVE SPACES TO WS-ARG
    CALL "RMBDISP" USING RMB-CALL
    ADD 1 TO WS-CHECKED
    IF RMB-STATUS = 0
        ADD 1 TO WS-FAILED
        DISPLAY "invalid: no error from " FUNCTION TRIM(RMB-FN-NAME) " form " RMB-FORM
    ELSE
        IF RMB-FORM NOT = 4 AND RMB-D-ARG-LEN = 0 AND RMB-STATUS < 1000
            ADD 1 TO WS-FAILED
            DISPLAY "invalid: no argument name from " FUNCTION TRIM(RMB-FN-NAME) " status " RMB-STATUS
        END-IF
    END-IF.

CHECK-UNCERTAIN.
    *> kerr_isco_radius_rg: plain value, uncertain value, propagated value and the standard deviation.
    MOVE "kerr_isco_radius_rg" TO RMB-FN-NAME
    MOVE 0.5 TO RMB-X(1)
    MOVE 0 TO RMB-SD(1)
    MOVE 1 TO RMB-FORM
    CALL "RMBDISP" USING RMB-CALL
    MOVE RMB-OUT-VALUE TO WS-PLAIN-VALUE
    MOVE 0.01 TO RMB-SD(1)
    MOVE 3 TO RMB-FORM
    CALL "RMBDISP" USING RMB-CALL
    ADD 1 TO WS-CHECKED
    IF RMB-STATUS NOT = 0 OR RMB-U-VALUE NOT = WS-PLAIN-VALUE OR RMB-U-STD-DEV <= 0
        ADD 1 TO WS-FAILED
        DISPLAY "invalid: uncertain form of kerr_isco_radius_rg is wrong"
    END-IF
    COMPUTE WS-DIFF = RMB-U-STD-DEV
    MOVE 4 TO RMB-FORM
    CALL "RMBDISP" USING RMB-CALL
    ADD 1 TO WS-CHECKED
    IF RMB-STATUS NOT = 0 OR RMB-U-VALUE NOT = WS-PLAIN-VALUE OR RMB-U-STD-DEV NOT = WS-DIFF
        ADD 1 TO WS-FAILED
        DISPLAY "invalid: propagate form of kerr_isco_radius_rg is wrong"
    END-IF
    *> a negative standard deviation gives the kind BAD-STD-DEV and the name of the input
    MOVE -1 TO RMB-SD(1)
    MOVE 3 TO RMB-FORM
    CALL "RMBDISP" USING RMB-CALL
    ADD 1 TO WS-CHECKED
    IF RMB-STATUS NOT = RM-BLACKHOLE-UNCERTAIN-BAD-STD-DEV
        ADD 1 TO WS-FAILED
        DISPLAY "invalid: negative std_dev gave status " RMB-STATUS
    ELSE
        SET ADDRESS OF ARG-VIEW TO RMB-D-ARG-PTR
        MOVE ARG-VIEW(1:RMB-D-ARG-LEN) TO WS-ARG
        DISPLAY "invalid: bad std_dev names the argument " FUNCTION TRIM(WS-ARG)
    END-IF
    *> a correlation matrix that is not the identity but is not valid gives BAD-CORRELATION
    MOVE 0.01 TO RMB-SD(1)
    MOVE 1 TO RMB-CORR-GIVEN
    MOVE 2 TO RMB-CORR(1)
    MOVE 4 TO RMB-FORM
    CALL "RMBDISP" USING RMB-CALL
    ADD 1 TO WS-CHECKED
    IF RMB-STATUS NOT = RM-BLACKHOLE-UNCERTAIN-BAD-CORRELATION
        ADD 1 TO WS-FAILED
        DISPLAY "invalid: bad correlation gave status " RMB-STATUS
    END-IF
    MOVE 0 TO RMB-CORR-GIVEN.
