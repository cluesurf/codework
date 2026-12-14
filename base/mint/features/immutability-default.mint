component CounterDemo {
  state counter : Number = 0

  fun deriveValues : Tuple(Number, Number) {
    let base = 10
    let nextValue = base + 5
    {base, nextValue}
  }

  fun bumpTwice : Promise(Void) {
    next { counter: counter + 1 }
    next { counter: counter + 1 }
  }

  fun render : Html {
    <span>"#{counter}"</span>
  }
}
