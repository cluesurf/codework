; Compile directly to a standalone native binary: clang -O2 hello.ll -o hello
@.str = private unnamed_addr constant [12 x i8] c"Hello, Ada!\00"
declare i32 @puts(ptr)

define i32 @main() {
entry:
  %res = call i32 @puts(ptr @.str)
  ret i32 0
}
