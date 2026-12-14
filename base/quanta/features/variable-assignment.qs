contract ScoreTracker {
  fn computeScore() -> i64 {
    let mut score: i64 = 10;
    score = score + 15;
    score = 40;
    return score;
  }

  entry verify_score() {
    guard computeScore() == 40;
  }
}
