Option _Explicit

Dim alpha As Long, beta As Long
alpha = 10
beta = 25
SwapValues alpha, beta
Print alpha; beta
End

Sub SwapValues (leftVal As Long, rightVal As Long)
    Dim temp As Long
    temp = leftVal
    leftVal = rightVal
    rightVal = temp
End Sub
