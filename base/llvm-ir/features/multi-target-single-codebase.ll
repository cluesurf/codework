; Single target-neutral LLVM IR module compiled to native x86_64 or wasm32
@.fmt = private unnamed_addr constant [11 x i8] c"Hello, %s!\00"
declare i32 @sprintf(ptr, ptr, ...)

define i32 @greet(ptr %buf, ptr %name) {
entry:
  %n = call i32 (ptr, ptr, ...) @sprintf(ptr %buf, ptr @.fmt, ptr %name)
  ret i32 %n
}
