typeside ClampTy = literal {
  imports sql
  java_functions
    clamp : Integer, Integer, Integer -> Integer = "
      if (input[0] < input[1]) { return input[1]; }
      if (input[0] > input[2]) { return input[2]; }
      return input[0];
    "
}

schema S = literal : ClampTy {
  entities Sample
  attributes result : Sample -> Integer
}
