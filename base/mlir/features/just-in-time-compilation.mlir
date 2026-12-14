// Execute immediately via ORC JIT: mlir-opt --convert-scf-to-cf --convert-func-to-llvm | mlir-runner
module {
  func.func @sum_step(%n: i64) -> i64 {
    %c0 = arith.constant 0 : i64
    %c1 = arith.constant 1 : i64
    %limit = arith.addi %n, %c1 : i64
    %total = scf.for %i = %c1 to %limit step %c1 iter_args(%acc = %c0) -> (i64) : i64 {
      %next = arith.addi %acc, %i : i64
      scf.yield %next : i64
    }
    return %total : i64
  }
}
