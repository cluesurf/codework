$CONSOLE:ONLY
OPTION EXPLICIT

DECLARE SUB SievePrimes (limit AS LONG, primeCount AS _INTEGER64, lastPrime AS _INTEGER64, primeSum AS _INTEGER64)

DIM limit AS LONG
DIM iterations AS LONG
DIM sawLimit AS INTEGER
DIM i AS LONG
DIM primeCount AS _INTEGER64
DIM lastPrime AS _INTEGER64
DIM primeSum AS _INTEGER64

limit = 1000000
iterations = 1
sawLimit = 0
i = 1
DO WHILE i <= _COMMANDCOUNT
    IF COMMAND$(i) = "--iterations" AND i < _COMMANDCOUNT THEN
        iterations = VAL(COMMAND$(i + 1))
        IF iterations < 1 THEN iterations = 1
        i = i + 2
    ELSEIF sawLimit = 0 THEN
        limit = VAL(COMMAND$(i))
        sawLimit = 1
        i = i + 1
    ELSE
        i = i + 1
    END IF
LOOP

FOR i = 1 TO iterations
    CALL SievePrimes(limit, primeCount, lastPrime, primeSum)
NEXT i

PRINT LTRIM$(STR$(primeCount)); " "; LTRIM$(STR$(lastPrime)); " "; LTRIM$(STR$(primeSum))
SYSTEM

'$INCLUDE: 'code.bas'
