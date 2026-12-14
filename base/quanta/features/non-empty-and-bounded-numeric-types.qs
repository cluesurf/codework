contract BoundedScores {
  state {
    last_score: u8 limits(0..=100);
  }

  fn scaleScore(p: u8 limits(0..=100)) -> u16 {
    return (p as u16) * 10;
  }

  entry record_score(p: u8 limits(0..=100))
    writes(last_score)
  {
    last_score = p;
    let scaled: u16 = scaleScore(p);
    // Passing 120 fails static range bounds limits(0..=100)
    emit ScoreScaled(scaled);
  }

  event ScoreScaled(scaled: u16);
}
