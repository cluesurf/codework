module Closures {
  fun makeAdder (step : Number) : Function(Number, Number) {
    (value : Number) : Number { value + step }
  }

  fun demo : Number {
    let addFive = makeAdder(5)
    addFive(7)
  }
}
