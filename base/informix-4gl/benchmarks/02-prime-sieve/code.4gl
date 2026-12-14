# Sieve of Eratosthenes in Informix-4GL with exact DECIMAL(18, 0) sum
FUNCTION sieve_primes(limit_val)
    DEFINE limit_val INTEGER
    DEFINE is_prime DYNAMIC ARRAY OF SMALLINT
    DEFINE p DECIMAL(18, 0)
    DEFINE m DECIMAL(18, 0)
    DEFINE n INTEGER
    DEFINE prime_count DECIMAL(18, 0)
    DEFINE last_prime DECIMAL(18, 0)
    DEFINE prime_sum DECIMAL(18, 0)

    LET prime_count = 0
    LET last_prime = 0
    LET prime_sum = 0
    IF limit_val < 2 THEN
        RETURN prime_count, last_prime, prime_sum
    END IF

    LET is_prime[1] = 0
    LET is_prime[2] = 0
    FOR n = 2 TO limit_val
        LET is_prime[n + 1] = 1
    END FOR

    LET p = 2
    WHILE p * p <= limit_val
        IF is_prime[p + 1] != 0 THEN
            LET m = p * p
            WHILE m <= limit_val
                LET is_prime[m + 1] = 0
                LET m = m + p
            END WHILE
        END IF
        LET p = p + 1
    END WHILE

    FOR n = 2 TO limit_val
        IF is_prime[n + 1] != 0 THEN
            LET prime_count = prime_count + 1
            LET last_prime = n
            LET prime_sum = prime_sum + n
        END IF
    END FOR

    RETURN prime_count, last_prime, prime_sum
END FUNCTION
