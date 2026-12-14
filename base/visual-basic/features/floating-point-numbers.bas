Option Explicit

Public Function CircleArea(ByVal Radius As Double) As Double
    CircleArea = 3.141592653589793 * Radius * Radius
End Function

Public Sub Main()
    Debug.Print CircleArea(2.5) ' 19.6349540849362
    On Error Resume Next
    Dim OverflowVal As Double
    OverflowVal = 1# / 0#       ' Raises Error 11 (Division by zero) in VB6
    Debug.Print "DivByZero Err:", Err.Number
End Sub
