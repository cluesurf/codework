// Compute twice the supplied integer
typeside DoubleTy = literal {
  imports sql
  java_functions
    doubleValue : Integer -> Integer = "return 2 * input[0];" // multiply by 2
}

schema S = literal : DoubleTy {
  entities Num
  attributes out : Num -> Integer
}
