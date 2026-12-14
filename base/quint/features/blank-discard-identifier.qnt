module blank_discard_identifier {
  pure def pickSecond(first: a, second: b, selector: (a, b) => b): b =
    selector(first, second)

  pure def secondValue(pair: (a, b)): b =
    pickSecond(pair._1, pair._2, (_, keep) => keep)

  run discardTest = {
    assert(secondValue((10, 42)) == 42 and secondValue(("skip", "keep")) == "keep")
  }
}
