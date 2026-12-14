Function circleArea(ByVal radius As Double) As Double
    Return 3.141592653589793 * radius * radius
End Function

Dim As Double zero = 0.0
Dim As Double posInf = 1.0 / zero
Dim As Double nanVal = zero / zero
Print circleArea(2.5), posInf, (nanVal <> nanVal)
