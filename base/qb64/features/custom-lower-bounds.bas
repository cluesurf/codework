Option _Explicit

Dim temps(-2 To 2) As Integer
temps(-2) = -10
temps(-1) = -5
temps(0) = 0
temps(1) = 5
temps(2) = 10

Print LBound(temps); UBound(temps)
Print temps(-2) + temps(2)
End
