let classifyScore = (score: int): string =>
  switch score {
  | 100 => "perfect"
  | n if n >= 80 && n <= 99 => "strong"
  | n if n >= 60 && n <= 79 => "passing"
  | _ => "retry"
  }

assert(classifyScore(100) == "perfect")
assert(classifyScore(88) == "strong")
assert(classifyScore(65) == "passing")
assert(classifyScore(42) == "retry")
Console.log((classifyScore(100), classifyScore(88), classifyScore(65), classifyScore(42)))
