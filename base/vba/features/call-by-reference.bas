Option Explicit

Public Sub SwapValues(ByRef leftVal As Long, ByRef rightVal As Long)
    Dim temp As Long
    temp = leftVal
    leftVal = rightVal
    rightVal = temp
End Sub

Public Sub DemoSwap()
    Dim alpha As Long, beta As Long
    alpha = 10: beta = 25
    SwapValues alpha, beta
    Debug.Print alpha, beta ' 25, 10
End Sub
