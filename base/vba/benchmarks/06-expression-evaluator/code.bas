Attribute VB_Name = "Code"
Option Explicit

Private Function IsIdent(ByVal tok As String) As Boolean
    If Len(tok) = 0 Then Exit Function
    Dim c As Integer
    c = Asc(Left$(tok, 1))
    If Not ((c >= 65 And c <= 90) Or (c >= 97 And c <= 122) Or c = 95) Then Exit Function
    Dim i As Long
    For i = 2 To Len(tok)
        c = Asc(Mid$(tok, i, 1))
        If Not ((c >= 65 And c <= 90) Or (c >= 97 And c <= 122) Or (c >= 48 And c <= 57) Or c = 95) Then Exit Function
    Next i
    IsIdent = True
End Function

Private Function IsDigits(ByVal text As String) As Boolean
    If Len(text) = 0 Then Exit Function
    Dim i As Long
    Dim c As Integer
    For i = 1 To Len(text)
        c = Asc(Mid$(text, i, 1))
        If c < 48 Or c > 57 Then Exit Function
    Next i
    IsDigits = True
End Function

Private Function IsNumberToken(ByVal tok As String) As Boolean
    Dim body As String
    If Left$(tok, 1) = "-" Then body = Mid$(tok, 2) Else body = tok
    Dim dotPos As Long
    dotPos = InStr(1, body, ".")
    If dotPos = 0 Then
        IsNumberToken = IsDigits(body)
    Else
        Dim whole As String
        Dim frac As String
        whole = Left$(body, dotPos - 1)
        frac = Mid$(body, dotPos + 1)
        If InStr(1, frac, ".") > 0 Then Exit Function
        IsNumberToken = IsDigits(whole) And IsDigits(frac)
    End If
End Function

Private Function Tokenize(ByVal line As String) As Collection
    Dim tokens As Collection
    Set tokens = New Collection
    Dim i As Long
    Dim n As Long
    Dim ch As String
    Dim startIdx As Long
    n = Len(line)
    i = 1
    Do While i <= n
        ch = Mid$(line, i, 1)
        If ch = " " Or ch = vbTab Or ch = vbCr Or ch = vbLf Then
            i = i + 1
        ElseIf ch = "(" Or ch = ")" Then
            tokens.Add ch
            i = i + 1
        Else
            startIdx = i
            Do While i <= n
                ch = Mid$(line, i, 1)
                If ch = " " Or ch = vbTab Or ch = vbCr Or ch = vbLf Or ch = "(" Or ch = ")" Then Exit Do
                i = i + 1
            Loop
            tokens.Add Mid$(line, startIdx, i - startIdx)
        End If
    Loop
    Set Tokenize = tokens
End Function

Private Function EvalParse(ByVal tokens As Collection, ByRef pos As Long, ByVal envNames As Collection, ByVal envVals As Collection, ByRef errKind As String) As Double
    If pos > tokens.Count Then
        errKind = "syntax_error"
        Exit Function
    End If
    Dim tok As String
    tok = CStr(tokens(pos))
    pos = pos + 1
    If tok = ")" Then
        errKind = "syntax_error"
        Exit Function
    End If
    If tok <> "(" Then
        If IsNumberToken(tok) Then
            EvalParse = Val(tok)
            Exit Function
        End If
        If IsIdent(tok) Then
            Dim k As Long
            For k = envNames.Count To 1 Step -1
                If CStr(envNames(k)) = tok Then
                    EvalParse = CDbl(envVals(k))
                    Exit Function
                End If
            Next k
            errKind = "unbound_variable"
            Exit Function
        End If
        errKind = "syntax_error"
        Exit Function
    End If

    If pos > tokens.Count Or CStr(tokens(pos)) = ")" Then
        errKind = "syntax_error"
        Exit Function
    End If
    Dim head As String
    head = CStr(tokens(pos))
    pos = pos + 1

    If head = "let" Then
        If pos > tokens.Count Then errKind = "syntax_error": Exit Function
        Dim ident As String
        ident = CStr(tokens(pos))
        pos = pos + 1
        If Not IsIdent(ident) Then errKind = "syntax_error": Exit Function
        Dim bound As Double
        bound = EvalParse(tokens, pos, envNames, envVals, errKind)
        If Len(errKind) > 0 Then Exit Function
        envNames.Add ident
        envVals.Add bound
        Dim bodyVal As Double
        bodyVal = EvalParse(tokens, pos, envNames, envVals, errKind)
        envNames.Remove envNames.Count
        envVals.Remove envVals.Count
        If Len(errKind) > 0 Then Exit Function
        If pos > tokens.Count Or CStr(tokens(pos)) <> ")" Then errKind = "syntax_error": Exit Function
        pos = pos + 1
        EvalParse = bodyVal
        Exit Function
    End If

    Dim vals As Collection
    Set vals = New Collection
    Dim fnName As String
    If head = "call" Then
        If pos > tokens.Count Then errKind = "syntax_error": Exit Function
        fnName = CStr(tokens(pos))
        pos = pos + 1
        If Not IsIdent(fnName) Then errKind = "syntax_error": Exit Function
        Dim expected As Long
        Select Case fnName
            Case "abs": expected = 1
            Case "min", "max", "pow": expected = 2
            Case "clamp": expected = 3
            Case Else: expected = -1
        End Select
        Do While pos <= tokens.Count And CStr(tokens(pos)) <> ")"
            Dim argVal As Double
            argVal = EvalParse(tokens, pos, envNames, envVals, errKind)
            If Len(errKind) > 0 Then Exit Function
            vals.Add argVal
        Loop
        If pos > tokens.Count Or CStr(tokens(pos)) <> ")" Then errKind = "syntax_error": Exit Function
        pos = pos + 1
        If expected < 0 Then errKind = "unknown_function": Exit Function
        If vals.Count <> expected Then errKind = "arity_mismatch": Exit Function
        On Error GoTo MathFail
        Select Case fnName
            Case "abs": EvalParse = Abs(CDbl(vals(1)))
            Case "min": EvalParse = IIf(CDbl(vals(1)) < CDbl(vals(2)), CDbl(vals(1)), CDbl(vals(2)))
            Case "max": EvalParse = IIf(CDbl(vals(1)) > CDbl(vals(2)), CDbl(vals(1)), CDbl(vals(2)))
            Case "pow": EvalParse = CDbl(vals(1)) ^ CDbl(vals(2))
            Case "clamp"
                Dim hi As Double
                hi = IIf(CDbl(vals(1)) > CDbl(vals(2)), CDbl(vals(1)), CDbl(vals(2)))
                EvalParse = IIf(hi < CDbl(vals(3)), hi, CDbl(vals(3)))
        End Select
        On Error GoTo 0
        Exit Function
    End If

    If head = "neg" Or head = "+" Or head = "-" Or head = "*" Or head = "/" Then
        Do While pos <= tokens.Count And CStr(tokens(pos)) <> ")"
            Dim opVal As Double
            opVal = EvalParse(tokens, pos, envNames, envVals, errKind)
            If Len(errKind) > 0 Then Exit Function
            vals.Add opVal
        Loop
        If pos > tokens.Count Or CStr(tokens(pos)) <> ")" Then errKind = "syntax_error": Exit Function
        pos = pos + 1
        If head = "neg" Then
            If vals.Count <> 1 Then errKind = "arity_mismatch": Exit Function
            EvalParse = -CDbl(vals(1))
            Exit Function
        End If
        If vals.Count <> 2 Then errKind = "arity_mismatch": Exit Function
        On Error GoTo MathFail
        Select Case head
            Case "+": EvalParse = CDbl(vals(1)) + CDbl(vals(2))
            Case "-": EvalParse = CDbl(vals(1)) - CDbl(vals(2))
            Case "*": EvalParse = CDbl(vals(1)) * CDbl(vals(2))
            Case "/"
                If CDbl(vals(2)) = 0# Then errKind = "division_by_zero": Exit Function
                EvalParse = CDbl(vals(1)) / CDbl(vals(2))
        End Select
        On Error GoTo 0
        Exit Function
    End If

    errKind = "syntax_error"
    Exit Function
MathFail:
    errKind = "division_by_zero"
End Function

Public Function EvaluateLines(ByVal content As String) As String
    Dim rawLines() As String
    rawLines = Split(Replace(content, vbCrLf, vbLf), vbLf)
    Dim output As String
    Dim i As Long
    For i = LBound(rawLines) To UBound(rawLines)
        Dim line As String
        line = Trim$(rawLines(i))
        If Len(line) > 0 And Left$(line, 1) <> "#" Then
            Dim tokens As Collection
            Set tokens = Tokenize(line)
            Dim pos As Long
            Dim errKind As String
            Dim envNames As Collection
            Dim envVals As Collection
            pos = 1
            errKind = ""
            Set envNames = New Collection
            Set envVals = New Collection
            Dim valResult As Double
            valResult = EvalParse(tokens, pos, envNames, envVals, errKind)
            If Len(errKind) = 0 And pos <= tokens.Count Then errKind = "syntax_error"
            If Len(errKind) > 0 Then
                output = output & "error " & errKind & vbLf
            Else
                If Abs(valResult) < 0.000000000001 Then valResult = 0#
                Dim formatted As String
                formatted = Format$(valResult, "0.000000")
                If formatted = "-0.000000" Then formatted = "0.000000"
                output = output & "ok " & formatted & vbLf
            End If
        End If
    Next i
    If Len(output) > 0 And Right$(output, 1) = vbLf Then output = Left$(output, Len(output) - 1)
    EvaluateLines = output
End Function
