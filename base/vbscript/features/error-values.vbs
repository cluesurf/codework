Function SafeDivide(num, divisor)
    On Error Resume Next
    Dim result
    result = num / divisor
    If Err.Number = 11 Then
        Err.Clear
        SafeDivide = "#DIV/0!"
    Else
        SafeDivide = result
    End If
End Function

Function EvalFormula(divisor)
    Dim q
    q = SafeDivide(10, divisor)
    If q = "#DIV/0!" Then EvalFormula = q Else EvalFormula = q + 5
End Function

WScript.Echo EvalFormula(5) ' 7
WScript.Echo EvalFormula(0) ' #DIV/0!
