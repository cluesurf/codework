// Assign block label addresses into %target and jump indirectly with indirectbr
module {
  llvm.func @dispatch_label(%mode: i32) -> i32 {
    %c1 = llvm.mlir.constant(1 : i32) : i32
    %is_one = llvm.icmp "eq" %mode, %c1 : i32
    %lbl200 = llvm.blockaddress <function = @dispatch_label, tag = <id = 200>> : !llvm.ptr
    %lbl300 = llvm.blockaddress <function = @dispatch_label, tag = <id = 300>> : !llvm.ptr
    %target = llvm.select %is_one, %lbl200, %lbl300 : i1, !llvm.ptr
    llvm.indirectbr %target : !llvm.ptr, [^bb200, ^bb300]
  ^bb200:
    llvm.blocktag <id = 200>
    %r1 = llvm.mlir.constant(200 : i32) : i32
    llvm.return %r1 : i32
  ^bb300:
    llvm.blocktag <id = 300>
    %r2 = llvm.mlir.constant(300 : i32) : i32
    llvm.return %r2 : i32
  }
}
