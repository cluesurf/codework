Var probeCount As Integer = 0

Function SafeDivides(divisor As Integer, dividend As Integer) As Boolean
  Return (divisor <> 0) And (dividend Mod divisor = 0)
End Function

Function ProbeSideEffect() As Boolean
  probeCount = probeCount + 1
  Return True
End Function

Function VerifyShortCircuit() As Boolean
  Var safe As Boolean = SafeDivides(0, 10)
  Var skipped As Boolean = True Or ProbeSideEffect()
  Return (Not safe) And skipped And (probeCount = 0)
End Function
