* S-expression evaluator with TRY/CATCH structured errors in Visual FoxPro
DEFINE CLASS EvalState AS Custom
    nPos = 1
ENDDEFINE

DEFINE CLASS EnvBinding AS Custom
    cName = ""
    nVal = 0.0

    FUNCTION Init(tcName, tnVal)
        THIS.cName = tcName
        THIS.nVal = tnVal
    ENDFUNC
ENDDEFINE

FUNCTION FormatFixed6(tnVal)
    LOCAL lnClean, lcText
    lnClean = IIF(ABS(tnVal) < 0.000000000001, 0.0, tnVal)
    lcText = ALLTRIM(STR(lnClean, 24, 6))
    IF lcText == "-0.000000"
        RETURN "0.000000"
    ENDIF
    RETURN lcText
ENDFUNC

FUNCTION IsDigits(tcText)
    LOCAL lnLen, lnI, lnC
    lnLen = LEN(tcText)
    IF lnLen == 0
        RETURN .F.
    ENDIF
    FOR lnI = 1 TO lnLen
        lnC = ASC(SUBSTR(tcText, lnI, 1))
        IF lnC < 48 .OR. lnC > 57
            RETURN .F.
        ENDIF
    ENDFOR
    RETURN .T.
ENDFUNC

FUNCTION IsNumberTok(tcTok)
    LOCAL lcBody, lnDot, lcWhole, lcFrac
    IF EMPTY(tcTok)
        RETURN .F.
    ENDIF
    lcBody = IIF(LEFT(tcTok, 1) == "-", SUBSTR(tcTok, 2), tcTok)
    lnDot = AT(".", lcBody)
    IF lnDot == 0
        RETURN IsDigits(lcBody)
    ENDIF
    lcWhole = LEFT(lcBody, lnDot - 1)
    lcFrac = SUBSTR(lcBody, lnDot + 1)
    IF AT(".", lcFrac) > 0
        RETURN .F.
    ENDIF
    RETURN IsDigits(lcWhole) .AND. IsDigits(lcFrac)
ENDFUNC

FUNCTION IsIdent(tcTok)
    LOCAL lnLen, lnI, lnC
    lnLen = LEN(tcTok)
    IF lnLen == 0
        RETURN .F.
    ENDIF
    lnC = ASC(LEFT(tcTok, 1))
    IF !((lnC >= 65 .AND. lnC <= 90) .OR. (lnC >= 97 .AND. lnC <= 122) .OR. lnC == 95)
        RETURN .F.
    ENDIF
    FOR lnI = 2 TO lnLen
        lnC = ASC(SUBSTR(tcTok, lnI, 1))
        IF !((lnC >= 65 .AND. lnC <= 90) .OR. (lnC >= 97 .AND. lnC <= 122) .OR. (lnC >= 48 .AND. lnC <= 57) .OR. lnC == 95)
            RETURN .F.
        ENDIF
    ENDFOR
    RETURN .T.
ENDFUNC

FUNCTION TokenizeExpr(tcLine)
    LOCAL loToks, lnLen, lnI, lnStart, lnC
    loToks = CREATEOBJECT("Collection")
    lnLen = LEN(tcLine)
    lnI = 1
    DO WHILE lnI <= lnLen
        lnC = ASC(SUBSTR(tcLine, lnI, 1))
        IF lnC == 32 .OR. lnC == 9 .OR. lnC == 13 .OR. lnC == 10
            lnI = lnI + 1
        ELSEIF lnC == 40 .OR. lnC == 41
            loToks.Add(CHR(lnC))
            lnI = lnI + 1
        ELSE
            lnStart = lnI
            DO WHILE lnI <= lnLen
                lnC = ASC(SUBSTR(tcLine, lnI, 1))
                IF lnC == 32 .OR. lnC == 9 .OR. lnC == 13 .OR. lnC == 10 .OR. lnC == 40 .OR. lnC == 41
                    EXIT
                ENDIF
                lnI = lnI + 1
            ENDDO
            loToks.Add(SUBSTR(tcLine, lnStart, lnI - lnStart))
        ENDIF
    ENDDO
    RETURN loToks
ENDFUNC

FUNCTION EvalExpr(toToks, toState, toEnv)
    LOCAL lnLen, lcTok, lcHead, lcIdent, lcFn, lnK, lnVal, lnOut, lnExp, loArgs, loChild, loItem
    lnLen = toToks.Count
    IF toState.nPos > lnLen
        THROW "syntax_error"
    ENDIF
    lcTok = toToks.Item(toState.nPos)
    toState.nPos = toState.nPos + 1

    IF lcTok == ")"
        THROW "syntax_error"
    ENDIF

    IF !(lcTok == "(")
        IF IsNumberTok(lcTok)
            RETURN VAL(lcTok)
        ENDIF
        IF IsIdent(lcTok)
            FOR lnK = toEnv.Count TO 1 STEP -1
                loItem = toEnv.Item(lnK)
                IF loItem.cName == lcTok
                    RETURN loItem.nVal
                ENDIF
            ENDFOR
            THROW "unbound_variable"
        ENDIF
        THROW "syntax_error"
    ENDIF

    IF toState.nPos > lnLen .OR. toToks.Item(toState.nPos) == ")"
        THROW "syntax_error"
    ENDIF
    lcHead = toToks.Item(toState.nPos)
    toState.nPos = toState.nPos + 1

    IF lcHead == "let"
        IF toState.nPos > lnLen
            THROW "syntax_error"
        ENDIF
        lcIdent = toToks.Item(toState.nPos)
        toState.nPos = toState.nPos + 1
        IF !IsIdent(lcIdent)
            THROW "syntax_error"
        ENDIF
        lnVal = EvalExpr(toToks, toState, toEnv)
        loChild = CREATEOBJECT("Collection")
        FOR lnK = 1 TO toEnv.Count
            loChild.Add(toEnv.Item(lnK))
        ENDFOR
        loChild.Add(CREATEOBJECT("EnvBinding", lcIdent, lnVal))
        lnOut = EvalExpr(toToks, toState, loChild)
        IF toState.nPos > lnLen .OR. !(toToks.Item(toState.nPos) == ")")
            THROW "syntax_error"
        ENDIF
        toState.nPos = toState.nPos + 1
        RETURN lnOut
    ENDIF

    IF lcHead == "call"
        IF toState.nPos > lnLen
            THROW "syntax_error"
        ENDIF
        lcFn = toToks.Item(toState.nPos)
        toState.nPos = toState.nPos + 1
        IF !IsIdent(lcFn)
            THROW "syntax_error"
        ENDIF
        loArgs = CREATEOBJECT("Collection")
        DO WHILE toState.nPos <= lnLen .AND. !(toToks.Item(toState.nPos) == ")")
            loArgs.Add(EvalExpr(toToks, toState, toEnv))
        ENDDO
        IF toState.nPos > lnLen .OR. !(toToks.Item(toState.nPos) == ")")
            THROW "syntax_error"
        ENDIF
        toState.nPos = toState.nPos + 1

        DO CASE
            CASE lcFn == "abs"
                lnExp = 1
            CASE lcFn == "min" .OR. lcFn == "max" .OR. lcFn == "pow"
                lnExp = 2
            CASE lcFn == "clamp"
                lnExp = 3
            OTHERWISE
                THROW "unknown_function"
        ENDCASE
        IF loArgs.Count != lnExp
            THROW "arity_mismatch"
        ENDIF

        DO CASE
            CASE lcFn == "abs"
                lnOut = ABS(loArgs.Item(1))
            CASE lcFn == "min"
                lnOut = MIN(loArgs.Item(1), loArgs.Item(2))
            CASE lcFn == "max"
                lnOut = MAX(loArgs.Item(1), loArgs.Item(2))
            CASE lcFn == "pow"
                IF (loArgs.Item(1) == 0 .AND. loArgs.Item(2) < 0) .OR. (loArgs.Item(1) < 0 .AND. loArgs.Item(2) != INT(loArgs.Item(2)))
                    THROW "division_by_zero"
                ENDIF
                lnOut = loArgs.Item(1) ^ loArgs.Item(2)
            OTHERWISE
                lnOut = MIN(MAX(loArgs.Item(1), loArgs.Item(2)), loArgs.Item(3))
        ENDCASE
        IF (lnOut - lnOut) != 0
            THROW "division_by_zero"
        ENDIF
        RETURN lnOut
    ENDIF

    IF lcHead == "neg" .OR. lcHead == "+" .OR. lcHead == "-" .OR. lcHead == "*" .OR. lcHead == "/"
        loArgs = CREATEOBJECT("Collection")
        DO WHILE toState.nPos <= lnLen .AND. !(toToks.Item(toState.nPos) == ")")
            loArgs.Add(EvalExpr(toToks, toState, toEnv))
        ENDDO
        IF toState.nPos > lnLen .OR. !(toToks.Item(toState.nPos) == ")")
            THROW "syntax_error"
        ENDIF
        toState.nPos = toState.nPos + 1

        IF lcHead == "neg"
            IF loArgs.Count != 1
                THROW "arity_mismatch"
            ENDIF
            RETURN -loArgs.Item(1)
        ENDIF
        IF loArgs.Count != 2
            THROW "arity_mismatch"
        ENDIF
        DO CASE
            CASE lcHead == "+"
                lnOut = loArgs.Item(1) + loArgs.Item(2)
            CASE lcHead == "-"
                lnOut = loArgs.Item(1) - loArgs.Item(2)
            CASE lcHead == "*"
                lnOut = loArgs.Item(1) * loArgs.Item(2)
            OTHERWISE
                IF loArgs.Item(2) == 0
                    THROW "division_by_zero"
                ENDIF
                lnOut = loArgs.Item(1) / loArgs.Item(2)
        ENDCASE
        IF (lnOut - lnOut) != 0
            THROW "division_by_zero"
        ENDIF
        RETURN lnOut
    ENDIF

    THROW "syntax_error"
ENDFUNC

FUNCTION EvaluateLines(tcContent)
    LOCAL ARRAY laLines[1]
    LOCAL lnCount, lnI, lcLine, loToks, loState, loEnv, lnVal, lcOut, loErr, lcKind
    lnCount = ALINES(laLines, tcContent, 0, CHR(10))
    lcOut = ""

    FOR lnI = 1 TO lnCount
        lcLine = ALLTRIM(STRTRAN(STRTRAN(laLines[lnI], CHR(13), ""), CHR(9), " "))
        IF !EMPTY(lcLine) .AND. !(LEFT(lcLine, 1) == "#")
            loToks = TokenizeExpr(lcLine)
            loState = CREATEOBJECT("EvalState")
            loEnv = CREATEOBJECT("Collection")
            TRY
                lnVal = EvalExpr(loToks, loState, loEnv)
                IF loState.nPos <= loToks.Count
                    THROW "syntax_error"
                ENDIF
                lcOut = lcOut + IIF(EMPTY(lcOut), "", CHR(10)) + "ok " + FormatFixed6(lnVal)
            CATCH TO loErr
                lcKind = IIF(VARTYPE(loErr.UserValue) == "C" .AND. !EMPTY(loErr.UserValue), loErr.UserValue, "division_by_zero")
                lcOut = lcOut + IIF(EMPTY(lcOut), "", CHR(10)) + "error " + lcKind
            ENDTRY
        ENDIF
    ENDFOR
    RETURN lcOut
ENDFUNC
