// Lower to native binary: mlir-translate --mlir-to-llvmir hello.mlir | clang -x ir - -o hello
module {
  llvm.mlir.global internal constant @msg("Hello, Ada!\00") : !llvm.array<12 x i8>
  llvm.func @puts(!llvm.ptr) -> i32

  llvm.func @main() -> i32 {
    %ptr = llvm.mlir.addressof @msg : !llvm.ptr
    %rc = llvm.call @puts(%ptr) : (!llvm.ptr) -> i32
    %c0 = llvm.mlir.constant(0 : i32) : i32
    llvm.return %c0 : i32
  }
}
