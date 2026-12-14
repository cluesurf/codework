; Native 16-bit IEEE half and bfloat arithmetic and storage size
define { half, half, i64, bfloat } @halfAndBfloat() {
entry:
  %a = fptrunc float 1.5 to half
  %b = fptrunc float 2.25 to half
  %sum = fadd half %a, %b
  %quant = fptrunc float 1000.5 to half
  %sz = ptrtoint ptr getelementptr (half, ptr null, i32 1) to i64
  %bf = fptrunc float 1.5 to bfloat
  %r0 = insertvalue { half, half, i64, bfloat } undef, half %sum, 0
  %r1 = insertvalue { half, half, i64, bfloat } %r0, half %quant, 1
  %r2 = insertvalue { half, half, i64, bfloat } %r1, i64 %sz, 2
  %r3 = insertvalue { half, half, i64, bfloat } %r2, bfloat %bf, 3
  ret { half, half, i64, bfloat } %r3
}
