Option Explicit

Public Sub Main()
    ' Classic VB ^ is left-associative and binds tighter than unary minus
    Debug.Print 2 ^ 3 ^ 2     ' 64  ((2 ^ 3) ^ 2)
    Debug.Print 2 ^ (3 ^ 2)   ' 512
    Debug.Print -2 ^ 2        ' -4  (-(2 ^ 2))
    Debug.Print (-2) ^ 2      ' 4
End Sub
