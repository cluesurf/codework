Option Explicit

Public Function SumOfSquares() As Long
    Dim i As Long
    Dim total As Long
    For i = 1 To 5 Step 1
        total = total + (i * i)
    Next i
    SumOfSquares = total ' 55
End Function
