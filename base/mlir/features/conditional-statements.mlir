// Structured if / else if / else dispatching on the numeric sign of n
module {
  func.func private @append_log(%log: !llvm.ptr, %tag: i32)
  func.func @record_sign(%n: i32, %log: !llvm.ptr) {
    %c0 = arith.constant 0 : i32
    %pos = arith.cmpi sgt, %n, %c0 : i32
    scf.if %pos {
      %tag_pos = arith.constant 1 : i32
      func.call @append_log(%log, %tag_pos) : (!llvm.ptr, i32) -> ()
    } else {
      %zero = arith.cmpi eq, %n, %c0 : i32
      scf.if %zero {
        %tag_zero = arith.constant 0 : i32
        func.call @append_log(%log, %tag_zero) : (!llvm.ptr, i32) -> ()
      } else {
        %tag_neg = arith.constant -1 : i32
        func.call @append_log(%log, %tag_neg) : (!llvm.ptr, i32) -> ()
      }
    }
    return
  }
}
