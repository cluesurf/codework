// Brace-delimited regions in MLIR implement conditional bounds clamping
module {
  func.func @clamp(%value: i32, %low: i32, %high: i32) -> i32 {
    %too_low = arith.cmpi slt, %value, %low : i32
    %res = scf.if %too_low -> (i32) {
      scf.yield %low : i32
    } else {
      %too_high = arith.cmpi sgt, %value, %high : i32
      %inner = scf.if %too_high -> (i32) {
        scf.yield %high : i32
      } else {
        scf.yield %value : i32
      }
      scf.yield %inner : i32
    }
    return %res : i32
  }
}
