; Target-independent IR cross-compiled with one LLVM toolchain:
;   llc -mtriple=x86_64-unknown-linux-gnu -filetype=obj hello.ll -o hello-linux.o
;   llc -mtriple=aarch64-apple-darwin -filetype=obj hello.ll -o hello-macos.o
@.str = private unnamed_addr constant [12 x i8] c"Hello, Ada!\00"
declare i32 @puts(ptr)

define i32 @main() {
entry:
  call i32 @puts(ptr @.str)
  ret i32 0
}
