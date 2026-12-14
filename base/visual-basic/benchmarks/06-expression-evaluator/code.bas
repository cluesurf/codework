Attribute VB_Name = "Code"
Option Explicit

Private Function FormatFixed6(ByVal value As Double) As String
    Dim clean As Double
    clean = value
    If Abs(clean) < 0.000000000001 Then clean = 0#
    Dim negative As Boolean
    negative = (clean < 0#)
    Dim magnitude As Double
    magnitude = Abs(clean)
    Dim scaled As Variant
    scaled = Int(CDec(magnitude) * CDec(1000000) + CDec(0.5))
    Dim whole As Variant
    whole = Int(scaled / CDec(1000000))
    Dim frac As Long
    frac = CLng(scaled - whole * CDec(1000000))
    Dim fracText As String
    fracText = Right$("000000" & CStr(frac), 6)
    If negative And scaled > 0 Then
        FormatFixed6 = "-" & CStr(whole) & "." & fracText
    Else
        FormatFixed6 = CStr(whole) & "." & fracText
    End If
End Function

Private Function IsDigits(ByVal text As String) As Boolean
    Dim i As Long
    Dim ch As Integer
    If Len(text) = 0 Then Exit Function
    For i = 1 To Len(text)
        ch = Asc(Mid$(text, i, 1))
        If ch < 48 Or ch > 57 Then Exit Function
    Next i
    IsDigits = True
End Function

Private Function IsNumberToken(ByVal token As String) As Boolean
    Dim body As String
    Dim dotPos As Long
    If Len(token) = 0 Then Exit Function
    body = token
    If Left$(body, 1) = "-" Then body = Mid$(body, 2)
    dotPos = InStr(body, ".")
    If dotPos = 0 Then
        IsNumberToken = IsDigits(body)
        Exit Function
    End If
    Dim whole As String
    Dim frac As String
    whole = Left$(body, dotPos - 1)
    frac = Mid$(body, dotPos + 1)
    If InStr(frac, ".") > 0 Then Exit Function
    IsNumberToken = IsDigits(whole) And IsDigits(frac)
End Function

Private Function IsIdentifier(ByVal token As String) As Boolean
    Dim i As Long
    Dim ch As Integer
    If Len(token) = 0 Then Exit Function
    ch = Asc(Mid$(token, 1, 1))
    If Not ((ch >= 65 And ch <= 90) Or (ch >= 97 And ch <= 122) Or ch = 95) Then Exit Function
    For i = 2 To Len(token)
        ch = Asc(Mid$(token, i, 1))
        If Not ((ch >= 65 And ch <= 90) Or (ch >= 97 And ch <= 122) Or (ch >= 48 And ch <= 57) Or ch = 95) Then Exit Function
    Next i
    IsIdentifier = True
End Function

Private Sub Tokenize(ByVal lineText As String, ByRef tokens() As String, ByRef tokenCount As Long)
    Dim capacity As Long
    Dim i As Long
    Dim n As Long
    Dim ch As Integer
    Dim startPos As Long
    capacity = 64
    ReDim tokens(0 To capacity - 1)
    tokenCount = 0
    n = Len(lineText)
    i = 1
    Do While i <= n
        ch = Asc(Mid$(lineText, i, 1))
        If ch = 32 Or ch = 9 Or ch = 13 Or ch = 10 Then
            i = i + 1
        ElseIf ch = 40 Or ch = 41 Then
            If tokenCount >= capacity Then
                capacity = capacity * 2
                ReDim Preserve tokens(0 To capacity - 1)
            End If
            tokens(tokenCount) = Chr$(ch)
            tokenCount = tokenCount + 1
            i = i + 1
        Else
            startPos = i
            Do While i <= n
                ch = Asc(Mid$(lineText, i, 1))
                If ch = 32 Or ch = 9 Or ch = 13 Or ch = 10 Or ch = 40 Or ch = 41 Then Exit Do
                i = i + 1
            Loop
            If tokenCount >= capacity Then
                capacity = capacity * 2
                ReDim Preserve tokens(0 To capacity - 1)
            End If
            tokens(tokenCount) = Mid$(lineText, startPos, i - startPos)
            tokenCount = tokenCount + 1
        End If
    Loop
End Sub

Private Function EvalExpr( _
    ByRef tokens() As String, _
    ByVal tokenCount As Long, _
    ByRef position As Long, _
    ByRef envNames() As String, _
    ByRef envValues() As Double, _
    ByVal envDepth As Long, _
    ByRef errorKind As String _
) As Double
    If position >= tokenCount Then
        errorKind = "syntax_error"
        Exit Function
    End If

    Dim tok As String
    tok = tokens(position)
    position = position + 1

    If tok = ")" Then
        errorKind = "syntax_error"
        Exit Function
    End If

    If tok <> "(" Then
        If IsNumberToken(tok) Then
            EvalExpr = Val(tok)
            Exit Function
        End If
        If IsIdentifier(tok) Then
            Dim k As Long
            For k = envDepth - 1 To 0 Step -1
                If envNames(k) = tok Then
                    EvalExpr = envValues(k)
                    Exit Function
                End If
            Next k
            errorKind = "unbound_variable"
            Exit Function
        End If
        errorKind = "syntax_error"
        Exit Function
    End If

    If position >= tokenCount Then
        errorKind = "syntax_error"
        Exit Function
    End If
    If tokens(position) = ")" Then
        errorKind = "syntax_error"
        Exit Function
    End If

    Dim head As String
    head = tokens(position)
    position = position + 1

    If head = "let" Then
        If position >= tokenCount Then
            errorKind = "syntax_error"
            Exit Function
        End If
        Dim ident As String
        ident = tokens(position)
        position = position + 1
        If Not IsIdentifier(ident) Then
            errorKind = "syntax_error"
            Exit Function
        End If
        Dim boundVal As Double
        boundVal = EvalExpr(tokens, tokenCount, position, envNames, envValues, envDepth, errorKind)
        If Len(errorKind) > 0 Then Exit Function
        If envDepth > UBound(envNames) Then
            ReDim Preserve envNames(0 To envDepth * 2 + 16)
            ReDim Preserve envValues(0 To envDepth * 2 + 16)
        End If
        envNames(envDepth) = ident
        envValues(envDepth) = boundVal
        Dim bodyVal As Double
        bodyVal = EvalExpr(tokens, tokenCount, position, envNames, envValues, envDepth + 1, errorKind)
        If Len(errorKind) > 0 Then Exit Function
        If position >= tokenCount Then
            errorKind = "syntax_error"
            Exit Function
        End If
        If tokens(position) <> ")" Then
            errorKind = "syntax_error"
            Exit Function
        End If
        position = position + 1
        EvalExpr = bodyVal
        Exit Function
    End If

    If head = "call" Then
        If position >= tokenCount Then
            errorKind = "syntax_error"
            Exit Function
        End If
        Dim fnName As String
        fnName = tokens(position)
        position = position + 1
        If Not IsIdentifier(fnName) Then
            errorKind = "syntax_error"
            Exit Function
        End If
        Dim argValues(0 To 15) As Double
        Dim argCount As Long
        Do While position < tokenCount And tokens(position) <> ")"
            Dim argVal As Double
            argVal = EvalExpr(tokens, tokenCount, position, envNames, envValues, envDepth, errorKind)
            If Len(errorKind) > 0 Then Exit Function
            If argCount <= 15 Then argValues(argCount) = argVal
            argCount = argCount + 1
        Loop
        If position >= tokenCount Or tokens(position) <> ")" Then
            errorKind = "syntax_error"
            Exit Function
        End If
        position = position + 1

        Dim expected As Long
        Select Case fnName
            Case "abs": expected = 1
            Case "min", "max", "pow": expected = 2
            Case "clamp": expected = 3
            Case Else
                errorKind = "unknown_function"
                Exit Function
        End Select
        If argCount <> expected Then
            errorKind = "arity_mismatch"
            Exit Function
        End If

        On Error GoTo MathErr
        Dim outVal As Double
        Select Case fnName
            Case "abs"
                outVal = Abs(argValues(0))
            Case "min"
                If argValues(0) < argValues(1) Then outVal = argValues(0) Else outVal = argValues(1)
            Case "max"
                If argValues(0) > argValues(1) Then outVal = argValues(0) Else outVal = argValues(1)
            Case "pow"
                If (argValues(0) = 0# And argValues(1) < 0#) Or (argValues(0) < 0# And argValues(1) <> Int(argValues(1))) Then
                    errorKind = "division_by_zero"
                    Exit Function
                End If
                outVal = argValues(0) ^ argValues(1)
            Case "clamp"
                outVal = argValues(0)
                If outVal < argValues(1) Then outVal = argValues(1)
                If outVal > argValues(2) Then outVal = argValues(2)
        End Select
        On Error GoTo 0
        EvalExpr = outVal
        Exit Function
    End If

    If head = "neg" Or head = "+" Or head = "-" Or head = "*" Or head = "/" Then
        Dim opArgs(0 To 15) As Double
        Dim opCount As Long
        Do While position < tokenCount And tokens(position) <> ")"
            Dim v As Double
            v = EvalExpr(tokens, tokenCount, position, envNames, envValues, envDepth, errorKind)
            If Len(errorKind) > 0 Then Exit Function
            If opCount <= 15 Then opArgs(opCount) = v
            opCount = opCount + 1
        Loop
        If position >= tokenCount Or tokens(position) <> ")" Then
            errorKind = "syntax_error"
            Exit Function
        End If
        position = position + 1

        If head = "neg" Then
            If opCount <> 1 Then
                errorKind = "arity_mismatch"
                Exit Function
            End If
            EvalExpr = -opArgs(0)
            Exit Function
        End If
        If opCount <> 2 Then
            errorKind = "arity_mismatch"
            Exit Function
        End If

        On Error GoTo MathErr
        Dim res As Double
        Select Case head
            Case "+": res = opArgs(0) + opArgs(1)
            Case "-": res = opArgs(0) - opArgs(1)
            Case "*": res = opArgs(0) * opArgs(1)
            Case "/"
                If opArgs(1) = 0# Then
                    errorKind = "division_by_zero"
                    Exit Function
                End If
                res = opArgs(0) / opArgs(1)
        End Select
        On Error GoTo 0
        EvalExpr = res
        Exit Function
    End If

    errorKind = "syntax_error"
    Exit Function

MathErr:
    errorKind = "division_by_zero"
End Function

Public Function EvaluateLines(ByVal content As String) As String
    Dim normalized As String
    normalized = Replace$(content, vbCrLf, vbLf)
    Dim lines() As String
    lines = Split(normalized, vbLf)

    Dim envNames() As String
    Dim envValues() As Double
    ReDim envNames(0 To 63)
    ReDim envValues(0 To 63)

    Dim tokens() As String
    Dim tokenCount As Long
    Dim i As Long
    Dim lineText As String
    Dim posIndex As Long
    Dim errKind As String
    Dim valOut As Double
    Dim output As String
    Dim lineOut As String

    For i = LBound(lines) To UBound(lines)
        lineText = Trim$(Replace$(lines(i), vbTab, " "))
        If Len(lineText) > 0 And Left$(lineText, 1) <> "#" Then
            Tokenize lineText, tokens, tokenCount
            posIndex = 0
            errKind = ""
            valOut = EvalExpr(tokens, tokenCount, posIndex, envNames, envValues, 0, errKind)
            If Len(errKind) > 0 Then
                lineOut = "error " & errKind
            ElseIf posIndex <> tokenCount Then
                lineOut = "error syntax_error"
            Else
                lineOut = "ok " & FormatFixed6(valOut)
            End If
            If Len(output) > 0 Then output = output & vbLf
            output = output & lineOut
        End If
    Next i
    EvaluateLines = output
End Function
