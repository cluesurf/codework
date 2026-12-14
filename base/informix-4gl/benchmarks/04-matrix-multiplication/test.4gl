# Harness for Informix-4GL matrix multiplication
MAIN
    DEFINE input_path VARCHAR(512)
    DEFINE iterations INTEGER
    DEFINE i, n, total, tok_count, len_l, p, start_p INTEGER
    DEFINE arg VARCHAR(512)
    DEFINE line_buf VARCHAR(4096)
    DEFINE tok VARCHAR(64)
    DEFINE tokens DYNAMIC ARRAY OF VARCHAR(64)
    DEFINE trace_val, sum_val, c00, cmid, cnn FLOAT
    DEFINE s_n, s_t, s_s, s_0, s_m, s_e VARCHAR(40)

    LET input_path = ""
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
            IF LENGTH(input_path) = 0 THEN
                LET input_path = arg
            END IF
            LET i = i + 1
        END IF
    END WHILE

    LET tok_count = 0
    CALL channel::open_file("in", input_path, "r")
    WHILE channel::read("in", [line_buf])
        LET len_l = LENGTH(line_buf)
        LET p = 1
        WHILE p <= len_l
            WHILE p <= len_l AND (line_buf[p, p] = " " OR line_buf[p, p] = ASCII(9))
                LET p = p + 1
            END WHILE
            IF p <= len_l THEN
                LET start_p = p
                WHILE p <= len_l AND line_buf[p, p] != " " AND line_buf[p, p] != ASCII(9)
                    LET p = p + 1
                END WHILE
                LET tok_count = tok_count + 1
                LET tokens[tok_count] = line_buf[start_p, p - 1]
            END IF
        END WHILE
    END WHILE
    CALL channel::close("in")

    LET n = tokens[1]
    LET total = n * n
    FOR i = 1 TO total
        CALL set_matrix_a(i, tokens[1 + i])
    END FOR
    FOR i = 1 TO total
        CALL set_matrix_b(i, tokens[1 + total + i])
    END FOR

    FOR i = 1 TO iterations
        CALL multiply_matrices(n) RETURNING trace_val, sum_val, c00, cmid, cnn
    END FOR

    LET s_n = n USING "<<<<<<<<<&"
    CALL format_fixed6(trace_val) RETURNING s_t
    CALL format_fixed6(sum_val) RETURNING s_s
    CALL format_fixed6(c00) RETURNING s_0
    CALL format_fixed6(cmid) RETURNING s_m
    CALL format_fixed6(cnn) RETURNING s_e

    DISPLAY "size ", s_n CLIPPED
    DISPLAY "trace ", s_t CLIPPED
    DISPLAY "sum ", s_s CLIPPED
    DISPLAY "corners ", s_0 CLIPPED, " ", s_m CLIPPED, " ", s_e CLIPPED
END MAIN
