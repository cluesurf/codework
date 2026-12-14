Class TrackedBuffer
  Private Property mLabel As String
  Private Property mLog() As String

  Sub Constructor(label As String, log() As String)
    mLabel = label
    mLog = log
  End Sub

  Sub Destructor()
    mLog.Add(mLabel)
  End Sub
End Class

Function TestArc() As String()
  Var log() As String
  Var first As New TrackedBuffer("alpha", log)
  Var second As TrackedBuffer = first
  first = Nil
  second = Nil
  Return log
End Function
