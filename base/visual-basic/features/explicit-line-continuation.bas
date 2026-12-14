Option Explicit

Public Function ComputeTotal() As Long
    Dim Total As Long
    Total = 10 _
        + 20 _
        + 30
    ComputeTotal = Total
End Function

Public Sub Main()
    Debug.Print ComputeTotal() ' 60
End Sub
