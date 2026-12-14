Sub SwapValues(ByRef leftVal, ByRef rightVal)
    Dim temp
    temp = leftVal
    leftVal = rightVal
    rightVal = temp
End Sub

Dim alpha, beta
alpha = 10
beta = 25
SwapValues alpha, beta
WScript.Echo alpha & ", " & beta ' 25, 10
