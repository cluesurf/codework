SUB SievePrimes (limit AS LONG, primeCount AS _INTEGER64, lastPrime AS _INTEGER64, primeSum AS _INTEGER64)
    primeCount = 0
    lastPrime = 0
    primeSum = 0
    IF limit < 2 THEN EXIT SUB

    REDIM isPrime(0 TO limit) AS _UNSIGNED _BYTE
    DIM n AS LONG
    DIM p AS LONG
    DIM m AS LONG

    isPrime(0) = 0
    isPrime(1) = 0
    FOR n = 2 TO limit
        isPrime(n) = 1
    NEXT n

    p = 2
    DO WHILE _INTEGER64(p) * _INTEGER64(p) <= _INTEGER64(limit)
        IF isPrime(p) <> 0 THEN
            m = p * p
            DO WHILE m <= limit
                isPrime(m) = 0
                m = m + p
            LOOP
        END IF
        p = p + 1
    LOOP

    FOR n = 2 TO limit
        IF isPrime(n) <> 0 THEN
            primeCount = primeCount + 1
            lastPrime = n
            primeSum = primeSum + n
        END IF
    NEXT n
END SUB
