Class Node
  Property Label As String
  Sub Constructor(label As String)
    Self.Label = label
  End Sub
End Class

Function TestWeakRef() As Boolean
  Var strongNode As New Node("cache")
  Var weakNode As New WeakRef(strongNode)
  strongNode = Nil
  Return weakNode.Value Is Nil
End Function
