/* ASCII word frequency counter using Progress ABL indexed TEMP-TABLE */
DEFINE TEMP-TABLE ttWord NO-UNDO
    FIELD cWord  AS CHARACTER CASE-SENSITIVE
    FIELD iCount AS INT64
    INDEX idxWord IS UNIQUE PRIMARY cWord
    INDEX idxSort iCount DESCENDING cWord ASCENDING.

PROCEDURE countWords:
    DEFINE INPUT  PARAMETER plcContent  AS LONGCHAR  NO-UNDO.
    DEFINE INPUT  PARAMETER piTopN      AS INTEGER   NO-UNDO.
    DEFINE OUTPUT PARAMETER pcTopLines  AS LONGCHAR  NO-UNDO.
    DEFINE OUTPUT PARAMETER piTotal     AS INT64     NO-UNDO.
    DEFINE OUTPUT PARAMETER piUnique    AS INTEGER   NO-UNDO.

    DEFINE VARIABLE iLen   AS INTEGER   NO-UNDO.
    DEFINE VARIABLE iPos   AS INTEGER   NO-UNDO.
    DEFINE VARIABLE iCode  AS INTEGER   NO-UNDO.
    DEFINE VARIABLE cCur   AS CHARACTER NO-UNDO INITIAL "".
    DEFINE VARIABLE iShown AS INTEGER   NO-UNDO INITIAL 0.

    EMPTY TEMP-TABLE ttWord.
    ASSIGN
        pcTopLines = ""
        piTotal    = 0
        piUnique   = 0.

    iLen = LENGTH(plcContent, "RAW").
    DO iPos = 1 TO iLen:
        iCode = ASC(SUBSTRING(plcContent, iPos, 1)).
        IF iCode >= 65 AND iCode <= 90 THEN
            cCur = cCur + CHR(iCode + 32).
        ELSE IF iCode >= 97 AND iCode <= 122 THEN
            cCur = cCur + CHR(iCode).
        ELSE IF cCur <> "" THEN DO:
            piTotal = piTotal + 1.
            FIND ttWord WHERE ttWord.cWord = cCur NO-ERROR.
            IF AVAILABLE ttWord THEN
                ttWord.iCount = ttWord.iCount + 1.
            ELSE DO:
                CREATE ttWord.
                ASSIGN
                    ttWord.cWord  = cCur
                    ttWord.iCount = 1
                    piUnique      = piUnique + 1.
            END.
            cCur = "".
        END.
    END.

    IF cCur <> "" THEN DO:
        piTotal = piTotal + 1.
        FIND ttWord WHERE ttWord.cWord = cCur NO-ERROR.
        IF AVAILABLE ttWord THEN
            ttWord.iCount = ttWord.iCount + 1.
        ELSE DO:
            CREATE ttWord.
            ASSIGN
                ttWord.cWord  = cCur
                ttWord.iCount = 1
                piUnique      = piUnique + 1.
        END.
    END.

    FOR EACH ttWord USE-INDEX idxSort:
        IF iShown >= piTopN THEN LEAVE.
        pcTopLines = pcTopLines + ttWord.cWord + " " + STRING(ttWord.iCount) + CHR(10).
        iShown = iShown + 1.
    END.
END PROCEDURE.
