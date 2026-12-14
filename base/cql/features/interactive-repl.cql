// Interactive CQL IDE / session evaluating x = 21 and x * 2
typeside ReplTy = literal {
  imports sql
  constants x : Integer
  java_functions
    mul : Integer, Integer -> Integer = "return input[0] * input[1];"
  equations x = 21
}

schema Eval = literal : ReplTy {
  entities Out
  attributes val : Out -> Integer
}

instance Session = literal : Eval {
  generators out : Out
  equations out.val = mul(x, 2)
}
