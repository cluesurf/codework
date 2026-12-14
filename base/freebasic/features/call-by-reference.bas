Sub swapValues(ByRef lhs As Integer, ByRef rhs As Integer)
    Dim As Integer holder = lhs
    lhs = rhs
    rhs = holder
End Sub

Dim As Integer alpha = 10, beta = 25
swapValues(alpha, beta)
Print alpha, beta
