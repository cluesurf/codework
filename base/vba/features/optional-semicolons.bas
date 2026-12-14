Option Explicit

Public Function SumPair(ByVal a As Long, ByVal b As Long) As Long
    Dim leftVal As Long
    Dim rightVal As Long
    leftVal = a + 1
    rightVal = b + 1
    SumPair = leftVal + rightVal
End Function
