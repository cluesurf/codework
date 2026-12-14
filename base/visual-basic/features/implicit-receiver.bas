Option Explicit

' Class module Counter: Public Value As Long; Public Sub Add(ByVal Delta As Long)
Public Sub Main()
    Dim Box As Counter
    Set Box = New Counter
    Box.Value = 10
    With Box
        .Add 5
        .Add 3
        Debug.Print .Value ' 18
    End With
End Sub
