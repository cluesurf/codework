module assertions {
  var lastQuotient: int

  action init = { lastQuotient' = 0 }

  action positiveRatio(numerator: int, denominator: int) = all {
    assert(denominator > 0),
    lastQuotient' = numerator / denominator,
  }

  run positiveRatioTest = {
    init
      .then(positiveRatio(10, 2))
      .then(assert(lastQuotient == 5))
  }
}
