Option Explicit

Public Function Halvings(ByVal N As Long) As Long
    Dim Steps As Long
    Do While N > 1
        N = N \ 2
        Steps = Steps + 1
    Loop
    Halvings = Steps
End Function

Public Sub Main()
    Debug.Print Halvings(1), Halvings(16) ' 0  4
End Sub
