; Inline target add instruction with register constraints
define i64 @addAsm(i64 %a, i64 %b) {
entry:
  %sum = call i64 asm "add $1, $0", "=r,r,0"(i64 %b, i64 %a)
  ret i64 %sum
}
