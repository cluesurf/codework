Option _Explicit

Dim logText As String
RecordSign 7, logText
RecordSign 0, logText
RecordSign -4, logText
Print logText
End

Sub RecordSign (n As Long, logOut As String)
    If n > 0 Then
        logOut = logOut + "pos "
    ElseIf n = 0 Then
        logOut = logOut + "zero "
    Else
        logOut = logOut + "neg "
    End If
End Sub
