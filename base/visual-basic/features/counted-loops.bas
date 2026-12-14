Option Explicit

Public Function SumOfSquares() As Long
    Dim I As Long
    Dim Total As Long
    For I = 1 To 5 Step 1
        Total = Total + (I * I)
    Next I
    SumOfSquares = Total
End Function

Public Sub Main()
    Debug.Print SumOfSquares() ' 55
End Sub
