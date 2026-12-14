Option Explicit

Public Function CircleArea(ByVal radius As Double) As Double
    CircleArea = 3.14159265358979 * radius * radius
End Function

Public Sub DemoFloat()
    Dim area As Double
    area = CircleArea(2.5)
    Debug.Print area ' 19.6349540849362
    ' Division by 0.0 raises Run-time error 11 in VBA rather than returning Inf/NaN
End Sub
