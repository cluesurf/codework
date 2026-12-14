# Harness for Informix-4GL hello world
MAIN
    DEFINE iterations INTEGER
    DEFINE i INTEGER
    DEFINE arg VARCHAR(128)
    DEFINE message VARCHAR(32)

    LET iterations = 1
    LET i = 1
    WHILE i <= NUM_ARGS()
        LET arg = ARG_VAL(i)
        IF arg = "--iterations" AND i < NUM_ARGS() THEN
            LET iterations = ARG_VAL(i + 1)
            IF iterations < 1 THEN
                LET iterations = 1
            END IF
            LET i = i + 2
        ELSE
            LET i = i + 1
        END IF
    END WHILE

    FOR i = 1 TO iterations
        CALL hello_world() RETURNING message
    END FOR

    DISPLAY message CLIPPED
END MAIN
