Module ScopeExample
  Private Const baseValue As Integer = 10

  Public Function AddBase(x As Integer) As Integer
    Return x + baseValue
  End Function

  Public Function CallFromShadowed() As Integer
    Var baseValue As Integer = 100
    Return AddBase(5)
  End Function
End Module
