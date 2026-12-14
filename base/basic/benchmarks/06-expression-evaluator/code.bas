' S-expression evaluator in structured BASIC (FreeBASIC)

Type EvalResult
    value As Double
    nextPos As Long
    errorKind As String
End Type

Function IsFiniteDouble(ByVal value As Double) As Boolean
    Return (value - value) = 0.0
End Function

Function FormatFixed6(ByVal value As Double) As String
    Dim As Double clean = value
    If Abs(clean) < 1e-12 Then clean = 0.0
    Dim As Boolean negative = (clean < 0.0)
    Dim As Double magnitude = Abs(clean)
    Dim As LongInt scaled = Int(magnitude * 1000000.0 + 0.5)
    Dim As LongInt whole = scaled \ 1000000
    Dim As LongInt frac = scaled Mod 1000000
    Dim As String fracText = Str(frac)
    Do While Len(fracText) < 6
        fracText = "0" & fracText
    Loop
    Dim As String signPrefix = ""
    If negative AndAlso scaled > 0 Then signPrefix = "-"
    Return signPrefix & Str(whole) & "." & fracText
End Function

Function IsDigits(ByRef text As String) As Boolean
    Dim As Long length = Len(text)
    If length = 0 Then Return False
    For i As Long = 1 To length
        Dim As Integer ch = Asc(text, i)
        If ch < 48 OrElse ch > 57 Then Return False
    Next
    Return True
End Function

Function IsNumberToken(ByRef token As String) As Boolean
    If Len(token) = 0 Then Return False
    Dim As String body = token
    If Left(body, 1) = "-" Then body = Mid(body, 2)
    Dim As Long dotPos = InStr(body, ".")
    If dotPos = 0 Then Return IsDigits(body)
    Dim As String whole = Left(body, dotPos - 1)
    Dim As String frac = Mid(body, dotPos + 1)
    If InStr(frac, ".") > 0 Then Return False
    Return IsDigits(whole) AndAlso IsDigits(frac)
End Function

Function IsIdentifier(ByRef token As String) As Boolean
    Dim As Long length = Len(token)
    If length = 0 Then Return False
    Dim As Integer c0 = Asc(token, 1)
    If Not ((c0 >= 65 AndAlso c0 <= 90) OrElse (c0 >= 97 AndAlso c0 <= 122) OrElse c0 = 95) Then Return False
    For i As Long = 2 To length
        Dim As Integer ch = Asc(token, i)
        If Not ((ch >= 65 AndAlso ch <= 90) OrElse (ch >= 97 AndAlso ch <= 122) OrElse (ch >= 48 AndAlso ch <= 57) OrElse ch = 95) Then
            Return False
        End If
    Next
    Return True
End Function

Sub TokenizeLine(ByRef lineText As String, tokens() As String, ByRef tokenCount As Long)
    Dim As Long length = Len(lineText)
    Dim As Long i = 1
    Dim As Long capacity = 64
    ReDim tokens(0 To capacity - 1)
    tokenCount = 0

    Do While i <= length
        Dim As Integer ch = Asc(lineText, i)
        If ch = 32 OrElse ch = 9 OrElse ch = 13 OrElse ch = 10 Then
            i += 1
        ElseIf ch = 40 OrElse ch = 41 Then
            If tokenCount >= capacity Then
                capacity *= 2
                ReDim Preserve tokens(0 To capacity - 1)
            End If
            tokens(tokenCount) = Chr(ch)
            tokenCount += 1
            i += 1
        Else
            Dim As Long startPos = i
            Do While i <= length
                Dim As Integer cur = Asc(lineText, i)
                If cur = 32 OrElse cur = 9 OrElse cur = 13 OrElse cur = 10 OrElse cur = 40 OrElse cur = 41 Then Exit Do
                i += 1
            Loop
            If tokenCount >= capacity Then
                capacity *= 2
                ReDim Preserve tokens(0 To capacity - 1)
            End If
            tokens(tokenCount) = Mid(lineText, startPos, i - startPos)
            tokenCount += 1
        End If
    Loop
End Sub

Function EvalTokens( _
    tokens() As String, _
    ByVal tokenCount As Long, _
    ByVal position As Long, _
    envNames() As String, _
    envValues() As Double, _
    ByVal envDepth As Long _
) As EvalResult
    Dim As EvalResult res
    res.value = 0.0
    res.nextPos = position
    res.errorKind = ""

    If position >= tokenCount Then
        res.errorKind = "syntax_error"
        Return res
    End If

    Dim As String tok = tokens(position)
    position += 1
    res.nextPos = position

    If tok = ")" Then
        res.errorKind = "syntax_error"
        Return res
    End If

    If tok <> "(" Then
        If IsNumberToken(tok) Then
            res.value = Val(tok)
            Return res
        End If
        If IsIdentifier(tok) Then
            For k As Long = envDepth - 1 To 0 Step -1
                If envNames(k) = tok Then
                    res.value = envValues(k)
                    Return res
                End If
            Next
            res.errorKind = "unbound_variable"
            Return res
        End If
        res.errorKind = "syntax_error"
        Return res
    End If

    If position >= tokenCount OrElse tokens(position) = ")" Then
        res.errorKind = "syntax_error"
        Return res
    End If

    Dim As String head = tokens(position)
    position += 1

    If head = "let" Then
        If position >= tokenCount Then
            res.errorKind = "syntax_error"
            Return res
        End If
        Dim As String ident = tokens(position)
        position += 1
        If Not IsIdentifier(ident) Then
            res.errorKind = "syntax_error"
            Return res
        End If
        Dim As EvalResult valRes = EvalTokens(tokens(), tokenCount, position, envNames(), envValues(), envDepth)
        If Len(valRes.errorKind) > 0 Then Return valRes

        If envDepth > UBound(envNames) Then
            ReDim Preserve envNames(0 To envDepth * 2 + 16)
            ReDim Preserve envValues(0 To envDepth * 2 + 16)
        End If
        envNames(envDepth) = ident
        envValues(envDepth) = valRes.value

        Dim As EvalResult bodyRes = EvalTokens(tokens(), tokenCount, valRes.nextPos, envNames(), envValues(), envDepth + 1)
        If Len(bodyRes.errorKind) > 0 Then Return bodyRes

        position = bodyRes.nextPos
        If position >= tokenCount OrElse tokens(position) <> ")" Then
            res.errorKind = "syntax_error"
            Return res
        End If
        bodyRes.nextPos = position + 1
        Return bodyRes
    End If

    If head = "call" Then
        If position >= tokenCount Then
            res.errorKind = "syntax_error"
            Return res
        End If
        Dim As String fnName = tokens(position)
        position += 1
        If Not IsIdentifier(fnName) Then
            res.errorKind = "syntax_error"
            Return res
        End If

        Dim As Long argCount = 0
        Dim argValues(0 To 15) As Double
        Do While position < tokenCount AndAlso tokens(position) <> ")"
            Dim As EvalResult argRes = EvalTokens(tokens(), tokenCount, position, envNames(), envValues(), envDepth)
            If Len(argRes.errorKind) > 0 Then Return argRes
            If argCount <= 15 Then argValues(argCount) = argRes.value
            argCount += 1
            position = argRes.nextPos
        Loop

        If position >= tokenCount OrElse tokens(position) <> ")" Then
            res.errorKind = "syntax_error"
            Return res
        End If
        position += 1
        res.nextPos = position

        Dim As Long expected = -1
        If fnName = "abs" Then
            expected = 1
        ElseIf fnName = "min" OrElse fnName = "max" OrElse fnName = "pow" Then
            expected = 2
        ElseIf fnName = "clamp" Then
            expected = 3
        End If

        If expected < 0 Then
            res.errorKind = "unknown_function"
            Return res
        End If
        If argCount <> expected Then
            res.errorKind = "arity_mismatch"
            Return res
        End If

        Dim As Double outVal = 0.0
        If fnName = "abs" Then
            outVal = Abs(argValues(0))
        ElseIf fnName = "min" Then
            outVal = IIf(argValues(0) < argValues(1), argValues(0), argValues(1))
        ElseIf fnName = "max" Then
            outVal = IIf(argValues(0) > argValues(1), argValues(0), argValues(1))
        ElseIf fnName = "pow" Then
            If (argValues(0) = 0.0 AndAlso argValues(1) < 0.0) OrElse (argValues(0) < 0.0 AndAlso argValues(1) <> Int(argValues(1))) Then
                res.errorKind = "division_by_zero"
                Return res
            End If
            outVal = argValues(0) ^ argValues(1)
        ElseIf fnName = "clamp" Then
            Dim As Double clamped = IIf(argValues(0) > argValues(1), argValues(0), argValues(1))
            outVal = IIf(clamped < argValues(2), clamped, argValues(2))
        End If

        If Not IsFiniteDouble(outVal) Then
            res.errorKind = "division_by_zero"
            Return res
        End If
        res.value = outVal
        Return res
    End If

    If head = "neg" OrElse head = "+" OrElse head = "-" OrElse head = "*" OrElse head = "/" Then
        Dim As Long argCount = 0
        Dim argValues(0 To 15) As Double
        Do While position < tokenCount AndAlso tokens(position) <> ")"
            Dim As EvalResult argRes = EvalTokens(tokens(), tokenCount, position, envNames(), envValues(), envDepth)
            If Len(argRes.errorKind) > 0 Then Return argRes
            If argCount <= 15 Then argValues(argCount) = argRes.value
            argCount += 1
            position = argRes.nextPos
        Loop

        If position >= tokenCount OrElse tokens(position) <> ")" Then
            res.errorKind = "syntax_error"
            Return res
        End If
        position += 1
        res.nextPos = position

        If head = "neg" Then
            If argCount <> 1 Then
                res.errorKind = "arity_mismatch"
                Return res
            End If
            res.value = -argValues(0)
            Return res
        End If

        If argCount <> 2 Then
            res.errorKind = "arity_mismatch"
            Return res
        End If

        Dim As Double outVal = 0.0
        If head = "+" Then
            outVal = argValues(0) + argValues(1)
        ElseIf head = "-" Then
            outVal = argValues(0) - argValues(1)
        ElseIf head = "*" Then
            outVal = argValues(0) * argValues(1)
        Else
            If argValues(1) = 0.0 Then
                res.errorKind = "division_by_zero"
                Return res
            End If
            outVal = argValues(0) / argValues(1)
        End If

        If Not IsFiniteDouble(outVal) Then
            res.errorKind = "division_by_zero"
            Return res
        End If
        res.value = outVal
        Return res
    End If

    res.errorKind = "syntax_error"
    Return res
End Function

Function EvaluateLines(ByRef content As String) As String
    Dim As Long length = Len(content)
    Dim As Long posIndex = 1
    Dim As String output = ""
    Dim As String nlChar = Chr(10)
    Dim envNames(0 To 63) As String
    Dim envValues(0 To 63) As Double
    Dim tokens() As String
    Dim As Long tokenCount = 0

    Do While posIndex <= length
        Dim As Long lineEnd = InStr(posIndex, content, nlChar)
        Dim As String rawLine
        If lineEnd = 0 Then
            rawLine = Mid(content, posIndex)
            posIndex = length + 1
        Else
            rawLine = Mid(content, posIndex, lineEnd - posIndex)
            posIndex = lineEnd + 1
        End If

        Dim As String trimmed = Trim(rawLine, Any Chr(32) & Chr(9) & Chr(13))
        If Len(trimmed) = 0 OrElse Left(trimmed, 1) = "#" Then Continue Do

        TokenizeLine(trimmed, tokens(), tokenCount)
        Dim As EvalResult res = EvalTokens(tokens(), tokenCount, 0, envNames(), envValues(), 0)
        Dim As String lineOut
        If Len(res.errorKind) > 0 Then
            lineOut = "error " & res.errorKind
        ElseIf res.nextPos <> tokenCount Then
            lineOut = "error syntax_error"
        Else
            lineOut = "ok " & FormatFixed6(res.value)
        End If

        If Len(output) > 0 Then output &= nlChar
        output &= lineOut
    Loop

    Return output
End Function
