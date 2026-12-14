$CONSOLE:ONLY
OPTION EXPLICIT

DECLARE SUB MultiplyMatrices (n AS LONG, a() AS DOUBLE, b() AS DOUBLE, traceVal AS DOUBLE, sumVal AS DOUBLE, c00 AS DOUBLE, cmid AS DOUBLE, cnn AS DOUBLE)
DECLARE FUNCTION FormatFixed6$ (val AS DOUBLE)

DIM inputPath AS STRING
DIM iterations AS LONG
DIM i AS LONG
DIM fh AS INTEGER
DIM n AS LONG
DIM total AS LONG
DIM traceVal AS DOUBLE
DIM sumVal AS DOUBLE
DIM c00 AS DOUBLE
DIM cmid AS DOUBLE
DIM cnn AS DOUBLE

inputPath = ""
iterations = 1
i = 1
DO WHILE i <= _COMMANDCOUNT
    IF COMMAND$(i) = "--iterations" AND i < _COMMANDCOUNT THEN
        iterations = VAL(COMMAND$(i + 1))
        IF iterations < 1 THEN iterations = 1
        i = i + 2
    ELSEIF LEN(inputPath) = 0 THEN
        inputPath = COMMAND$(i)
        i = i + 1
    ELSE
        i = i + 1
    END IF
LOOP

fh = FREEFILE
OPEN inputPath FOR INPUT AS #fh
INPUT #fh, n
total = n * n
REDIM a(0 TO total - 1) AS DOUBLE
REDIM b(0 TO total - 1) AS DOUBLE
FOR i = 0 TO total - 1
    INPUT #fh, a(i)
NEXT i
FOR i = 0 TO total - 1
    INPUT #fh, b(i)
NEXT i
CLOSE #fh

FOR i = 1 TO iterations
    CALL MultiplyMatrices(n, a(), b(), traceVal, sumVal, c00, cmid, cnn)
NEXT i

PRINT "size "; LTRIM$(STR$(n))
PRINT "trace "; FormatFixed6$(traceVal)
PRINT "sum "; FormatFixed6$(sumVal)
PRINT "corners "; FormatFixed6$(c00); " "; FormatFixed6$(cmid); " "; FormatFixed6$(cnn)
SYSTEM

'$INCLUDE: 'code.bas'
