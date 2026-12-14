Option Explicit

Public Sub Main()
    ' Int() floors toward negative infinity; \ truncates toward zero
    Debug.Print Int(7 / 2)   ' 3
    Debug.Print Int(-7 / 2)  ' -4 (floor division)
    Debug.Print 7 \ 2        ' 3
    Debug.Print -7 \ 2       ' -3 (truncation toward zero)
End Sub
