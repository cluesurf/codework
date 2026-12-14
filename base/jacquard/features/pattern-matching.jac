classifyScore : (Int) ->{} Text
classifyScore(score) = match score {
  | 100 -> "perfect"
  | s if s >= 80 && s <= 99 -> "strong"
  | s if s >= 60 && s <= 79 -> "passing"
  | _ -> "retry"
}

results = [classifyScore(100), classifyScore(88), classifyScore(65), classifyScore(42)]
