Class PartialSumThread Inherits Thread
  Property Items() As Integer
  Property PartialTotal As Integer

  Sub Run()
    Var sum As Integer = 0
    For Each n As Integer In Self.Items
      sum = sum + n
    Next
    Self.PartialTotal = sum
  End Sub
End Class

Function SumConcurrently() As Integer
  Var left As New PartialSumThread
  left.Items = Array(1, 2, 3)
  Var right As New PartialSumThread
  right.Items = Array(4, 5, 6)
  left.Start
  right.Start
  While left.State <> Thread.ThreadStates.NotRunning Or right.State <> Thread.ThreadStates.NotRunning
    App.DoEvents(1)
  Wend
  Return left.PartialTotal + right.PartialTotal
End Function
