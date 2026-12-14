Function CircleArea(radius)
    CircleArea = 3.141592653589793 * radius * radius
End Function

WScript.Echo CircleArea(2.5) ' 19.6349540849362
On Error Resume Next
Dim overflowVal
overflowVal = 1.0 / 0.0
WScript.Echo Err.Description ' Division by zero
