module HigherOrder {
  fun applyTwice (fn : Function(Number, Number), value : Number) : Number {
    fn(fn(value))
  }

  fun demo : Number {
    applyTwice((x : Number) : Number { x + 3 }, 4)
  }
}
