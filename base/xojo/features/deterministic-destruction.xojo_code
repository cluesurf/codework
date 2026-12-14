Class ScopeGuard
  Private Property mName As String
  Private Property mLog() As String

  Sub Constructor(name As String, log() As String)
    mName = name
    mLog = log
  End Sub

  Sub Destructor()
    mLog.Add("drop:" + mName)
  End Sub
End Class

Function TestScopeOrder() As String()
  Var log() As String
  If True Then
    Var outerGuard As New ScopeGuard("outer", log)
    If True Then
      Var innerGuard As New ScopeGuard("inner", log)
    End If
  End If
  Return log
End Function
