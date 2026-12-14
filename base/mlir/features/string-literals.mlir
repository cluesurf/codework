// Escaped quotes and newline inside MLIR string attributes and LLVM globals
module attributes {greeting = "Hello, \"world\"\n"} {
  llvm.mlir.global internal constant @greeting("Hello, \"world\"\0A\00") : !llvm.array<16 x i8>

  llvm.func @last_char_is_lf() -> i1 {
    %ptr = llvm.mlir.addressof @greeting : !llvm.ptr
    %idx = llvm.mlir.constant(14 : i64) : i64
    %ch_ptr = llvm.getelementptr %ptr[%idx] : (!llvm.ptr, i64) -> !llvm.ptr, i8
    %ch = llvm.load %ch_ptr : !llvm.ptr -> i8
    %lf = llvm.mlir.constant(10 : i8) : i8
    %ok = llvm.icmp "eq" %ch, %lf : i8
    llvm.return %ok : i1
  }
}
