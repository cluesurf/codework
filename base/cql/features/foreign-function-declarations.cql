typeside LibTy = literal {
  imports sql
  java_functions
    abs : Integer -> Integer = "return java.lang.Math.abs(input[0]);"
}

schema Test = literal : LibTy {
  entities Case
  attributes out : Case -> Integer
}

instance I = literal : Test {
  generators a b : Case
  equations a.out = abs(-42) b.out = abs(17)
}
