module MathTools = {
  let square = (x: int): int => x * x

  module Test = {
    let run = (): unit => {
      assert(square(5) == 25)
      assert(square(-3) == 9)
    }
  }
}

let squared = MathTools.square(5)
assert(squared == 25)
// Nested `Test` submodule runs only when explicitly invoked.
MathTools.Test.run()
Console.log(squared)
