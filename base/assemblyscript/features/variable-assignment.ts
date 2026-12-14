export function finalScore(): i32 {
  let score: i32 = 10;
  score = score + 15;
  assert(score == 25);
  score = 40;
  return score;
}

assert(finalScore() == 40);
