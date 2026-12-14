Option Explicit

' Assuming class Counter has Public Value As Long and Sub Add(delta As Long)
Public Function RunCounter() As Long
    Dim counter As New Counter
    counter.Value = 10
    With counter
        .Add 5
        .Add 3
        RunCounter = .Value ' 18
    End With
End Function
