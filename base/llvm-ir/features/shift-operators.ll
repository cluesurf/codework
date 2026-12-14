; Left shift, arithmetic right shift, and logical right shift
define { i32, i32, i32 } @shiftOps() {
entry:
  %left = shl i32 3, 2
  %arith = ashr i32 -16, 2
  %logic = lshr i32 -16, 2
  %r0 = insertvalue { i32, i32, i32 } undef, i32 %left, 0
  %r1 = insertvalue { i32, i32, i32 } %r0, i32 %arith, 1
  %r2 = insertvalue { i32, i32, i32 } %r1, i32 %logic, 2
  ret { i32, i32, i32 } %r2
}
