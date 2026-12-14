Option Explicit

Public Sub DemoFloorDivision()
    ' Int() rounds toward -Infinity; integer division \ truncates toward 0
    Debug.Print Int(7 / 2)   ' 3
    Debug.Print Int(-7 / 2)  ' -4
    Debug.Print -7 \ 2       ' -3
End Sub
