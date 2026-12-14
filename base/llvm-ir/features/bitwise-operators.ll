; Bitwise AND, OR, XOR, and 4-bit masked NOT on 0b1100 and 0b1010
define { i32, i32, i32, i32 } @bitwiseOps() {
entry:
  %maskA = add i32 0, 12
  %maskB = add i32 0, 10
  %b_and = and i32 %maskA, %maskB
  %b_or = or i32 %maskA, %maskB
  %b_xor = xor i32 %maskA, %maskB
  %b_not = xor i32 %maskA, 15
  %r0 = insertvalue { i32, i32, i32, i32 } undef, i32 %b_and, 0
  %r1 = insertvalue { i32, i32, i32, i32 } %r0, i32 %b_or, 1
  %r2 = insertvalue { i32, i32, i32, i32 } %r1, i32 %b_xor, 2
  %r3 = insertvalue { i32, i32, i32, i32 } %r2, i32 %b_not, 3
  ret { i32, i32, i32, i32 } %r3
}
