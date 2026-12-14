$CONSOLE:ONLY
OPTION EXPLICIT

DECLARE FUNCTION HelloWorld$ ()

DIM iterations AS LONG
DIM i AS LONG
DIM message AS STRING

iterations = 1
i = 1
DO WHILE i <= _COMMANDCOUNT
    IF COMMAND$(i) = "--iterations" AND i < _COMMANDCOUNT THEN
        iterations = VAL(COMMAND$(i + 1))
        IF iterations < 1 THEN iterations = 1
        i = i + 2
    ELSE
        i = i + 1
    END IF
LOOP

FOR i = 1 TO iterations
    message = HelloWorld$
NEXT i

PRINT message
SYSTEM

'$INCLUDE: 'code.bas'
