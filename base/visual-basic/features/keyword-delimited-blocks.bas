Option Explicit

Public Function ClassifySign(ByVal N As Long) As String
    If N > 0 Then
        ClassifySign = "positive"
    ElseIf N < 0 Then
        ClassifySign = "negative"
    Else
        ClassifySign = "zero"
    End If
End Function

Public Sub Main()
    Debug.Print ClassifySign(7), ClassifySign(-3), ClassifySign(0)
End Sub
