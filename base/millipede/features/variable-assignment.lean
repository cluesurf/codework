mp def updateScore : UInt64 := do
  let mut score : UInt64 := 10
  score := score +% 15
  score := 40
  return score

#eval updateScore -- 40
