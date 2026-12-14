Attribute VB_Name = "Code"
Option Explicit

Public Function FormatFixed6(ByVal value As Double) As String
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

Public Sub ParseMatrices(ByVal content As String, ByRef size As Long, ByRef leftMat() As Double, ByRef rightMat() As Double)
    Dim cleaned As String
    cleaned = Replace$(Replace$(Replace$(content, vbCr, " "), vbLf, " "), vbTab, " ")
    Dim parts() As String
    parts = Split(cleaned, " ")

    Dim values() As String
    Dim countTokens As Long
    Dim i As Long
    ReDim values(0 To UBound(parts))
    For i = LBound(parts) To UBound(parts)
        If Len(parts(i)) > 0 Then
            values(countTokens) = parts(i)
            countTokens = countTokens + 1
        End If
    Next i

    size = CLng(Val(values(0)))
    Dim count As Long
    count = size * size
    ReDim leftMat(0 To count - 1)
    ReDim rightMat(0 To count - 1)
    For i = 0 To count - 1
        leftMat(i) = Val(values(1 + i))
        rightMat(i) = Val(values(1 + count + i))
    Next i
End Sub

Public Function MultiplyMatrices(ByVal size As Long, ByRef leftMat() As Double, ByRef rightMat() As Double) As String
    Dim count As Long
    count = size * size
    Dim product() As Double
    ReDim product(0 To count - 1)

    Dim row As Long
    Dim pivot As Long
    Dim col As Long
    Dim rowOffset As Long
    Dim pivotOffset As Long
    Dim factor As Double

    For row = 0 To size - 1
        rowOffset = row * size
        For pivot = 0 To size - 1
            factor = leftMat(rowOffset + pivot)
            pivotOffset = pivot * size
            For col = 0 To size - 1
                product(rowOffset + col) = product(rowOffset + col) + factor * rightMat(pivotOffset + col)
            Next col
        Next pivot
    Next row

    Dim trace As Double
    Dim totalSum As Double
    Dim i As Long
    For i = 0 To size - 1
        trace = trace + product(i * size + i)
    Next i
    For i = 0 To count - 1
        totalSum = totalSum + product(i)
    Next i

    Dim mid As Long
    mid = size \ 2
    MultiplyMatrices = "size " & CStr(size) & vbLf & _
        "trace " & FormatFixed6(trace) & vbLf & _
        "sum " & FormatFixed6(totalSum) & vbLf & _
        "corners " & FormatFixed6(product(0)) & " " & _
        FormatFixed6(product(mid * size + mid)) & " " & _
        FormatFixed6(product(count - 1))
End Function
