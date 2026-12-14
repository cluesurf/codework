typeside PureTy = literal {
  imports sql
  java_functions
    squareSum : Integer, Integer -> Integer = "return input[0] * input[0] + input[1] * input[1];"
}

schema Result = literal : PureTy {
  entities Pair
  attributes out : Pair -> Integer
}

instance I = literal : Result {
  generators p : Pair
  equations p.out = squareSum(3, 4)
}
