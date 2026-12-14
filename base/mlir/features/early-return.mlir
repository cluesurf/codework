// Return immediately upon finding the first even integer, else return -1
module {
  func.func @first_even(%nums: memref<?xi32>, %len: index) -> i32 {
    %c0 = arith.constant 0 : index
    %c1 = arith.constant 1 : index
    cf.br ^loop(%c0 : index)
  ^loop(%i: index):
    %in_bounds = arith.cmpi slt, %i, %len : index
    cf.cond_br %in_bounds, ^body, ^not_found
  ^body:
    %v = memref.load %nums[%i] : memref<?xi32>
    %is_odd = arith.trunci %v : i32 to i1
    %next = arith.addi %i, %c1 : index
    cf.cond_br %is_odd, ^loop(%next : index), ^found(%v : i32)
  ^found(%hit: i32):
    return %hit : i32
  ^not_found:
    %neg1 = arith.constant -1 : i32
    return %neg1 : i32
  }
}
