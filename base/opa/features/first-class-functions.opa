function int addOne(int x) {
  x + 1
}

function int square(int x) {
  x * x
}

function int applyAll(list(int -> int) operations, int initial) {
  match (operations) {
    case []: initial
    case [operation | rest]: applyAll(rest, operation(initial))
  }
}

pipeline = [addOne, square];
println("{applyAll(pipeline, 3)}");
