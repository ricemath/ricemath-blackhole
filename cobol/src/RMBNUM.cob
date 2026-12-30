*> RMBNUM: reads a number from text (digits, a point, an exponent such as e-5) into a COMP-2 item.
*> It keeps 17 significant digits, so a long decimal text does not lose its exponent.
IDENTIFICATION DIVISION.
PROGRAM-ID. RMBNUM.
DATA DIVISION.
WORKING-STORAGE SECTION.
01 WS-I PIC 9(4) COMP-5.
01 WS-LEN PIC 9(4) COMP-5.
01 WS-C PIC X.
01 WS-DIGITS PIC X(17).
01 WS-NSIG PIC 99 COMP-5.
01 WS-POINT PIC 9.
01 WS-DEXP PIC S9(6) COMP-5.
01 WS-EXP PIC S9(6) COMP-5.
01 WS-ESIGN PIC S9 COMP-5.
01 WS-NEG PIC 9.
01 WS-IN-EXP PIC 9.
01 WS-TXT PIC X(60).
01 WS-DE PIC -(6)9.
LINKAGE SECTION.
01 LS-TEXT PIC X(160).
01 LS-RESULT COMP-2.
PROCEDURE DIVISION USING LS-TEXT LS-RESULT.
MAIN-PARA.
    MOVE SPACES TO WS-DIGITS
    MOVE 0 TO WS-NSIG WS-POINT WS-DEXP WS-EXP WS-NEG WS-IN-EXP
    MOVE 1 TO WS-ESIGN
    MOVE FUNCTION LENGTH(FUNCTION TRIM(LS-TEXT TRAILING)) TO WS-LEN
    PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > WS-LEN
        MOVE LS-TEXT(WS-I:1) TO WS-C
        EVALUATE TRUE
            WHEN WS-IN-EXP = 1
                IF WS-C = "-"
                    MOVE -1 TO WS-ESIGN
                ELSE
                    IF WS-C >= "0" AND WS-C <= "9"
                        COMPUTE WS-EXP = WS-EXP * 10 + FUNCTION NUMVAL(WS-C)
                    END-IF
                END-IF
            WHEN WS-C = "e" OR WS-C = "E"
                MOVE 1 TO WS-IN-EXP
            WHEN WS-C = "-"
                MOVE 1 TO WS-NEG
            WHEN WS-C = "."
                MOVE 1 TO WS-POINT
            WHEN WS-C >= "0" AND WS-C <= "9"
                IF WS-NSIG < 17 AND (WS-NSIG > 0 OR WS-C NOT = "0")
                    ADD 1 TO WS-NSIG
                    MOVE WS-C TO WS-DIGITS(WS-NSIG:1)
                    IF WS-POINT = 1
                        SUBTRACT 1 FROM WS-DEXP
                    END-IF
                ELSE
                    IF WS-POINT = 1
                        IF WS-NSIG = 0
                            SUBTRACT 1 FROM WS-DEXP
                        END-IF
                    ELSE
                        IF WS-NSIG >= 17
                            ADD 1 TO WS-DEXP
                        END-IF
                    END-IF
                END-IF
            WHEN OTHER
                CONTINUE
        END-EVALUATE
    END-PERFORM
    IF WS-NSIG = 0
        MOVE 0 TO LS-RESULT
        GOBACK
    END-IF
    COMPUTE WS-DEXP = WS-DEXP + WS-ESIGN * WS-EXP
    MOVE WS-DEXP TO WS-DE
    MOVE SPACES TO WS-TXT
    STRING WS-DIGITS(1:WS-NSIG) "E" FUNCTION TRIM(WS-DE) DELIMITED BY SIZE INTO WS-TXT
    COMPUTE LS-RESULT = FUNCTION NUMVAL-F(WS-TXT)
    IF WS-NEG = 1
        COMPUTE LS-RESULT = 0 - LS-RESULT
    END-IF
    GOBACK.
END PROGRAM RMBNUM.
