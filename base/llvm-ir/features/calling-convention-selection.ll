; Explicit C calling convention (ccc) passed across a C-ABI boundary
declare ccc i32 @cConsumer(ptr, i32, i32)

define ccc i32 @addIntegers(i32 %left, i32 %right) {
entry:
  %sum = add nsw i32 %left, %right
  ret i32 %sum
}

define i32 @invokeAcrossCAbi() {
entry:
  %res = call ccc i32 @cConsumer(ptr @addIntegers, i32 19, i32 23)
  ret i32 %res
}
