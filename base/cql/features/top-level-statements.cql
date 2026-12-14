typeside Ty = literal {
  imports sql
  java_functions
    mul : Integer, Integer -> Integer = "return input[0] * input[1];"
}

schema Output = literal : Ty {
  entities Line
  attributes total : Line -> Integer
}

instance Answer = literal : Output {
  generators r : Line
  equations r.total = mul(6, 7)
}
