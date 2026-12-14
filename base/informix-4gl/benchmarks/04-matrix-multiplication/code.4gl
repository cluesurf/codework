# Dense IEEE-754 FLOAT i-k-j matrix multiplication in Informix-4GL
DEFINE g_a DYNAMIC ARRAY OF FLOAT
DEFINE g_b DYNAMIC ARRAY OF FLOAT
DEFINE g_c DYNAMIC ARRAY OF FLOAT

FUNCTION set_matrix_a(idx, val)
    DEFINE idx INTEGER
    DEFINE val FLOAT
    LET g_a[idx] = val
END FUNCTION

FUNCTION set_matrix_b(idx, val)
    DEFINE idx INTEGER
    DEFINE val FLOAT
    LET g_b[idx] = val
END FUNCTION

FUNCTION multiply_matrices(n)
    DEFINE n INTEGER
    DEFINE total, i, j, k, row_i, row_k, mid INTEGER
    DEFINE aik, trace_val, sum_val FLOAT

    LET total = n * n
    FOR i = 1 TO total
        LET g_c[i] = 0.0
    END FOR

    FOR i = 0 TO n - 1
        LET row_i = i * n
        FOR k = 0 TO n - 1
            LET aik = g_a[row_i + k + 1]
            LET row_k = k * n
            FOR j = 0 TO n - 1
                LET g_c[row_i + j + 1] = g_c[row_i + j + 1] + aik * g_b[row_k + j + 1]
            END FOR
        END FOR
    END FOR

    LET trace_val = 0.0
    LET sum_val = 0.0
    FOR i = 0 TO n - 1
        LET trace_val = trace_val + g_c[i * n + i + 1]
        LET row_i = i * n
        FOR j = 0 TO n - 1
            LET sum_val = sum_val + g_c[row_i + j + 1]
        END FOR
    END FOR

    LET mid = n / 2
    RETURN trace_val, sum_val, g_c[1], g_c[mid * n + mid + 1], g_c[total]
END FUNCTION

FUNCTION format_fixed6(val)
    DEFINE val FLOAT
    DEFINE buf VARCHAR(40)
    LET buf = val USING "--------------&.&&&&&&"
    RETURN buf CLIPPED
END FUNCTION
