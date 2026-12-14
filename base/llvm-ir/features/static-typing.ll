; Explicit parameter and return types verified before code generation
define i32 @lineTotal(i32 %unitPrice, i32 %quantity) {
entry:
  %total = mul nsw i32 %unitPrice, %quantity
  ret i32 %total
}

define i32 @main() {
entry:
  %res = call i32 @lineTotal(i32 15, i32 3)
  ret i32 %res
}
