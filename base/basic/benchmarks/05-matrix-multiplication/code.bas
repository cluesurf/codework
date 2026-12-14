' Dense IEEE-754 double i-k-j matrix multiplication in BASIC (FreeBASIC)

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

Sub ParseMatrices(ByRef content As String, ByRef size As Long, leftMat() As Double, rightMat() As Double)
    Dim As Long length = Len(content)
    Dim As Long index = 1
    Dim As Long countTokens = 0
    Dim As Long capacity = 1024
    Dim tokens() As String
    ReDim tokens(0 To capacity - 1)

    Do While index <= length
        Do While index <= length
            Dim As Integer ch = Asc(content, index)
            If ch <> 32 AndAlso ch <> 9 AndAlso ch <> 10 AndAlso ch <> 13 Then Exit Do
            index += 1
        Loop
        If index > length Then Exit Do
        Dim As Long startPos = index
        Do While index <= length
            Dim As Integer ch = Asc(content, index)
            If ch = 32 OrElse ch = 9 OrElse ch = 10 OrElse ch = 13 Then Exit Do
            index += 1
        Loop
        If countTokens >= capacity Then
            capacity *= 2
            ReDim Preserve tokens(0 To capacity - 1)
        End If
        tokens(countTokens) = Mid(content, startPos, index - startPos)
        countTokens += 1
    Loop

    size = ValInt(tokens(0))
    Dim As Long total = size * size
    ReDim leftMat(0 To total - 1)
    ReDim rightMat(0 To total - 1)
    For i As Long = 0 To total - 1
        leftMat(i) = Val(tokens(1 + i))
        rightMat(i) = Val(tokens(1 + total + i))
    Next
End Sub

Function MultiplyMatrices(ByVal size As Long, leftMat() As Double, rightMat() As Double) As String
    Dim As Long total = size * size
    Dim product() As Double
    ReDim product(0 To total - 1)

    For row As Long = 0 To size - 1
        Dim As Long rowOffset = row * size
        For pivot As Long = 0 To size - 1
            Dim As Double factor = leftMat(rowOffset + pivot)
            Dim As Long pivotOffset = pivot * size
            For col As Long = 0 To size - 1
                product(rowOffset + col) += factor * rightMat(pivotOffset + col)
            Next
        Next
    Next

    Dim As Double trace = 0.0
    Dim As Double totalSum = 0.0
    For i As Long = 0 To size - 1
        trace += product(i * size + i)
    Next
    For i As Long = 0 To total - 1
        totalSum += product(i)
    Next

    Dim As Long mid = size \ 2
    Dim As String nlChar = Chr(10)
    Return "size " & Str(size) & nlChar & _
        "trace " & FormatFixed6(trace) & nlChar & _
        "sum " & FormatFixed6(totalSum) & nlChar & _
        "corners " & FormatFixed6(product(0)) & " " & _
        FormatFixed6(product(mid * size + mid)) & " " & _
        FormatFixed6(product(total - 1))
End Function
