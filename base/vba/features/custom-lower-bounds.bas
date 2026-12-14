Option Explicit

Public Function SumEndpoints() As Long
    Dim temps(-2 To 2) As Long
    temps(-2) = -10
    temps(-1) = -5
    temps(0) = 0
    temps(1) = 5
    temps(2) = 10
    SumEndpoints = temps(-2) + temps(2) ' 0
End Function
