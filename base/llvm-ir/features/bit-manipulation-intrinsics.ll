; Built-in popcount, leading zeros, and rotate-left intrinsics
declare i32 @llvm.ctpop.i32(i32)
declare i32 @llvm.ctlz.i32(i32, i1 immarg)
declare i32 @llvm.fshl.i32(i32, i32, i32)

define { i32, i32, i32 } @inspectBits(i32 %value) {
entry:
  %pop = call i32 @llvm.ctpop.i32(i32 %value)
  %clz = call i32 @llvm.ctlz.i32(i32 %value, i1 false)
  %rol = call i32 @llvm.fshl.i32(i32 %value, i32 %value, i32 4)
  %r0 = insertvalue { i32, i32, i32 } undef, i32 %pop, 0
  %r1 = insertvalue { i32, i32, i32 } %r0, i32 %clz, 1
  %r2 = insertvalue { i32, i32, i32 } %r1, i32 %rol, 2
  ret { i32, i32, i32 } %r2
}
