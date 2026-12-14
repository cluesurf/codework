typeside Stats = literal {
  imports sql
  java_functions
    min : Integer, Integer -> Integer = "return Math.min(input[0], input[1]);"
    max : Integer, Integer -> Integer = "return Math.max(input[0], input[1]);"
}

schema Summary = literal : Stats {
  entities Bounds
  attributes low high : Bounds -> Integer
}

instance I = literal : Summary {
  generators b : Bounds
  equations b.low = min(3, 7) b.high = max(3, 7)
}
