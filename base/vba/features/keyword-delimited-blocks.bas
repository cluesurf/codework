Option Explicit

Public Function ClassifySign(ByVal n As Long) As String
    If n > 0 Then
        ClassifySign = "positive"
    ElseIf n < 0 Then
        ClassifySign = "negative"
    Else
        ClassifySign = "zero"
    End If
End Function
