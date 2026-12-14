Option Explicit

Public Sub DemoPower()
    ' VBA ^ is left-associative: 2 ^ 3 ^ 2 = (2 ^ 3) ^ 2 = 64
    Debug.Print 2 ^ 3 ^ 2    ' 64
    Debug.Print 2 ^ (3 ^ 2)  ' 512
    Debug.Print -2 ^ 2       ' -4 (power binds tighter than unary minus)
End Sub
