// Bounded counted loop accumulating 1^2 + 2^2 + 3^2 + 4^2 + 5^2 = 55
module {
  func.func @sum_squares() -> index {
    %c1 = arith.constant 1 : index
    %c6 = arith.constant 6 : index
    %c0 = arith.constant 0 : index
    %sum = scf.for %i = %c1 to %c6 step %c1 iter_args(%acc = %c0) -> (index) {
      %sq = arith.muli %i, %i : index
      %next = arith.addi %acc, %sq : index
      scf.yield %next : index
    }
    return %sum : index
  }
}
