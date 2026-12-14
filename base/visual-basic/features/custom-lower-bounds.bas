Option Explicit

Public Function SumEndpoints() As Long
    Dim Temps(-2 To 2) As Long
    Temps(-2) = -10
    Temps(-1) = -5
    Temps(0) = 0
    Temps(1) = 5
    Temps(2) = 10
    SumEndpoints = Temps(-2) + Temps(2)
End Function

Public Sub Main()
    Debug.Print SumEndpoints() ' 0
End Sub
