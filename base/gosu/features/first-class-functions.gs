function applyAll(steps : List<block(int) : int>, start : int) : int {
  var current = start
  for (step in steps) {
    current = step(current)
  }
  return current
}

var addOne : block(int) : int = \ x -> x + 1
var square : block(int) : int = \ x -> x * x
var pipeline : List<block(int) : int> = {addOne, square}

print(applyAll(pipeline, 3))
