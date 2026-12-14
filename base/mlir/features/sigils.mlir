// MLIR sigils distinguish attributes (#), symbols (@), and SSA values (%)
#meta = {active = 1 : i32}
module attributes {meta = #meta} {
  memref.global "private" constant @scores : memref<2xi32> = dense<[10, 20]>
  func.func @total_with_sigils() -> index {
    %count = arith.constant 2 : index
    %arr = memref.get_global @scores : memref<2xi32>
    %c0 = arith.constant 0 : index
    %len = memref.dim %arr, %c0 : memref<2xi32>
    %total = arith.addi %count, %len : index
    return %total : index
  }
}
