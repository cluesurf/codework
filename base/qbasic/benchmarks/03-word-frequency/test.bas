$CONSOLE:ONLY
OPTION EXPLICIT

DECLARE SUB CountWordFrequencies (content AS STRING, topN AS LONG, outWords() AS STRING, outCounts() AS LONG, outLen AS LONG, totalWords AS _INTEGER64, uniqueWords AS LONG)

DIM inputPath AS STRING
DIM topN AS LONG
DIM iterations AS LONG
DIM posArg AS LONG
DIM i AS LONG
DIM content AS STRING
DIM fh AS INTEGER
DIM fileLen AS _INTEGER64
DIM totalWords AS _INTEGER64
DIM uniqueWords AS LONG
DIM outLen AS LONG
REDIM outWords(1 TO 1) AS STRING
REDIM outCounts(1 TO 1) AS LONG

inputPath = ""
topN = 10
iterations = 1
posArg = 0
i = 1
DO WHILE i <= _COMMANDCOUNT
    IF COMMAND$(i) = "--iterations" AND i < _COMMANDCOUNT THEN
        iterations = VAL(COMMAND$(i + 1))
        IF iterations < 1 THEN iterations = 1
        i = i + 2
    ELSE
        posArg = posArg + 1
        IF posArg = 1 THEN
            inputPath = COMMAND$(i)
        ELSEIF posArg = 2 THEN
            topN = VAL(COMMAND$(i))
        END IF
        i = i + 1
    END IF
LOOP

content = ""
IF LEN(inputPath) > 0 THEN
    fh = FREEFILE
    OPEN inputPath FOR BINARY AS #fh
    fileLen = LOF(fh)
    IF fileLen > 0 THEN
        content = SPACE$(fileLen)
        GET #fh, 1, content
    END IF
    CLOSE #fh
END IF

FOR i = 1 TO iterations
    CALL CountWordFrequencies(content, topN, outWords(), outCounts(), outLen, totalWords, uniqueWords)
NEXT i

FOR i = 1 TO outLen
    PRINT outWords(i); " "; LTRIM$(STR$(outCounts(i)))
NEXT i
PRINT "total "; LTRIM$(STR$(totalWords)); " unique "; LTRIM$(STR$(uniqueWords))
SYSTEM

'$INCLUDE: 'code.bas'
