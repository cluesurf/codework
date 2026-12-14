# Harness for Informix-4GL prime sieve
MAIN
    DEFINE limit_val INTEGER
    DEFINE iterations INTEGER
    DEFINE saw_limit SMALLINT
    DEFINE i INTEGER
    DEFINE arg VARCHAR(128)
    DEFINE prime_count DECIMAL(18, 0)
    DEFINE last_prime DECIMAL(18, 0)
    DEFINE prime_sum DECIMAL(18, 0)
    DEFINE s1, s2, s3 VARCHAR(32)

    LET limit_val = 1000000
    LET iterations = 1
    LET saw_limit = 0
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
            IF saw_limit = 0 THEN
                LET limit_val = arg
                LET saw_limit = 1
            END IF
            LET i = i + 1
        END IF
    END WHILE

    FOR i = 1 TO iterations
        CALL sieve_primes(limit_val) RETURNING prime_count, last_prime, prime_sum
    END FOR

    LET s1 = prime_count USING "<<<<<<<<<<<<<<<<<&"
    LET s2 = last_prime USING "<<<<<<<<<<<<<<<<<&"
    LET s3 = prime_sum USING "<<<<<<<<<<<<<<<<<&"
    DISPLAY s1 CLIPPED, " ", s2 CLIPPED, " ", s3 CLIPPED
END MAIN
