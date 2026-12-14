// Data-parallel loop squaring every element independently across cores
module {
  func.func @square_all(%xs: memref<6xi32>, %ys: memref<6xi32>) {
    %c0 = arith.constant 0 : index
    %c6 = arith.constant 6 : index
    %c1 = arith.constant 1 : index
    scf.parallel (%i) = (%c0) to (%c6) step (%c1) {
      %v = memref.load %xs[%i] : memref<6xi32>
      %sq = arith.muli %v, %v : i32
      memref.store %sq, %ys[%i] : memref<6xi32>
      scf.reduce
    }
    return
  }
}
