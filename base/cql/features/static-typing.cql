typeside OrderTy = literal {
  imports sql
  java_functions
    lineTotal : Integer, Integer -> Integer = "return input[0] * input[1];"
}

schema Order = literal : OrderTy {
  entities Line
  attributes total : Line -> Integer
}

instance Sample = literal : Order {
  generators l : Line
  equations l.total = lineTotal(15, 3)
}
