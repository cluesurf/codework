Option Explicit

Public Sub RecordSign(ByVal n As Long, ByVal log As Collection)
    If n > 0 Then
        log.Add "pos"
    ElseIf n = 0 Then
        log.Add "zero"
    Else
        log.Add "neg"
    End If
End Sub
