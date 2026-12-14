; Direct mutation through a raw stack pointer
define i32 @mutateViaRawPtr() {
entry:
  %count = alloca i32, align 4
  store i32 10, ptr %count, align 4
  store i32 25, ptr %count, align 4
  %result = load i32, ptr %count, align 4
  ret i32 %result
}
