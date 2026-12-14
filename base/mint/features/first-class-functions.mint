module FunctionValues {
  fun addOne (n : Number) : Number {
    n + 1
  }

  fun square (n : Number) : Number {
    n * n
  }

  fun runPipeline : Number {
    let ops = [addOne, square]
    Array.reduce(ops, 3, (acc : Number, fn : Function(Number, Number)) : Number { fn(acc) })
  }
}
