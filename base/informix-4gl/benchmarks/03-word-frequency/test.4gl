# Harness for Informix-4GL word frequency
MAIN
    DEFINE input_path VARCHAR(512)
    DEFINE top_n INTEGER
    DEFINE iterations INTEGER
    DEFINE pos_arg INTEGER
    DEFINE i INTEGER
    DEFINE arg VARCHAR(512)

    LET input_path = ""
    LET top_n = 10
    LET iterations = 1
    LET pos_arg = 0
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
            LET pos_arg = pos_arg + 1
            IF pos_arg = 1 THEN
                LET input_path = arg
            ELSE
                IF pos_arg = 2 THEN
                    LET top_n = arg
                END IF
            END IF
            LET i = i + 1
        END IF
    END WHILE

    FOR i = 1 TO iterations
        CALL count_words_file(input_path, top_n)
    END FOR
END MAIN
