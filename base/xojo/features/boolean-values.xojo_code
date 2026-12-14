Function CheckBooleans() As Boolean
  Var isReady As Boolean = True
  Var hasError As Boolean = False
  Var ok As Boolean = isReady And Not hasError
  Var failed As Boolean = Not isReady Or hasError
  // Passing integer 1 where Boolean is required fails compilation
  Return ok And Not failed
End Function
