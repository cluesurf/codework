Function ClassifySign(n)
    If n > 0 Then
        ClassifySign = "positive"
    ElseIf n < 0 Then
        ClassifySign = "negative"
    Else
        ClassifySign = "zero"
    End If
End Function

WScript.Echo ClassifySign(7)
WScript.Echo ClassifySign(-3)
WScript.Echo ClassifySign(0)
