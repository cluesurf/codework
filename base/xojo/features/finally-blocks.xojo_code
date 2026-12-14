Sub RunWithCleanup(shouldFail As Boolean, log() As String)
  Try
    log.Add("open")
    If shouldFail Then
      Raise New RuntimeException
    End If
  Finally
    log.Add("closed")
  End Try
End Sub
