Option Explicit

Public Sub DemoFixedPoint()
    Dim a As Currency
    Dim b As Currency
    a = 12.5@
    b = 3.75@
    Debug.Print a + b        ' 16.25 (exact 64-bit scaled integer)
    Debug.Print 10@ * 2      ' 20
End Sub
