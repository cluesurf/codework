module pattern_matching {
  type ScoreBand = Perfect | Strong | Passing | Retry

  pure def toBand(score: int): ScoreBand =
    if (score == 100) Perfect
    else if (score >= 80 and score <= 99) Strong
    else if (score >= 60 and score <= 79) Passing
    else Retry

  pure def classifyScore(score: int): str =
    match toBand(score) {
      | Perfect => "perfect"
      | Strong => "strong"
      | Passing => "passing"
      | Retry => "retry"
    }

  run patternMatchingTest = {
    assert(
      classifyScore(100) == "perfect" and
      classifyScore(88) == "strong" and
      classifyScore(65) == "passing" and
      classifyScore(42) == "retry"
    )
  }
}
