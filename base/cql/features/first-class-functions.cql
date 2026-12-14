typeside OpsTy = literal {
  imports sql
  java_functions
    addOne : Integer -> Integer = "return input[0] + 1;"
    square : Integer -> Integer = "return input[0] * input[0];"
}

schema Val = literal : OpsTy {
  entities Box
  attributes v : Box -> Integer
}

query Pipe = literal : Val -> Val {
  entity Box -> { from b:Box attributes v -> square(addOne(b.v)) }
}
