Sub RecordSign(n As Integer, log() As String)
  If n > 0 Then
    log.Add("pos")
  ElseIf n = 0 Then
    log.Add("zero")
  Else
    log.Add("neg")
  End If
End Sub
