export function updateScore() {
  let score = 10
  score = score + 15
  score = 40
  return score
}

export function ScoreDisplay() {
  return <output>{updateScore()}</output>
}
