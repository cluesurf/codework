def computeScore : Nat := Id.run do
  let mut score := 10
  score := score + 15
  score := 40
  return score

theorem finalScore : computeScore = 40 :=
  rfl
