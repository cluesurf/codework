; Return twice the input integer
define i32 @doubleValue(i32 %n) {
entry:
  %doubled = mul nsw i32 %n, 2 ; multiply n by 2
  ret i32 %doubled             ; return 2 * n to caller
}
