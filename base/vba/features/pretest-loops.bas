Option Explicit

Public Function Halvings(ByVal n As Long) As Long
    Dim steps As Long
    Do While n > 1
        n = n \ 2
        steps = steps + 1
    Loop
    Halvings = steps
End Function
