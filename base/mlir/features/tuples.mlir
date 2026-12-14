// Heterogeneous anonymous pair ("Ada", 1843) with positional extraction
module {
  llvm.mlir.global internal constant @ada("Ada\00") : !llvm.array<4 x i8>

  llvm.func @make_pair() -> (!llvm.ptr, i32) {
    %name = llvm.mlir.addressof @ada : !llvm.ptr
    %year = llvm.mlir.constant(1843 : i32) : i32
    %u0 = llvm.mlir.undef : !llvm.struct<(!llvm.ptr, i32)>
    %p0 = llvm.insertvalue %name, %u0[0] : !llvm.struct<(!llvm.ptr, i32)>
    %pair = llvm.insertvalue %year, %p0[1] : !llvm.struct<(!llvm.ptr, i32)>
    %first = llvm.extractvalue %pair[0] : !llvm.struct<(!llvm.ptr, i32)>
    %second = llvm.extractvalue %pair[1] : !llvm.struct<(!llvm.ptr, i32)>
    llvm.return %first, %second : !llvm.ptr, i32
  }
}
