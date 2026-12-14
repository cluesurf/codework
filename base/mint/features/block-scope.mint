module BlockScopeDemo {
  fun inspectTotals : Tuple(Number, Number) {
    let total = 10

    let innerTotal =
      if (true) {
        let total = 25
        total
      } else {
        0
      }

    {innerTotal, total}
  }
}
