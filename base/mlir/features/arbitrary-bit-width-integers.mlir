// Non-power-of-two 5-bit and 12-bit integer arithmetic with overflow detection
module {
  func.func @custom_widths() -> (i5, i1, i12) {
    %a = arith.constant 12 : i5
    %b = arith.constant 7 : i5
    %sum = arith.addi %a, %b : i5
    %max = arith.constant 31 : i5
    %one = arith.constant 1 : i5
    %wrapped, %overflow = arith.addui_extended %max, %one : i5, i1
    %signed12 = arith.constant -2048 : i12
    return %sum, %overflow, %signed12 : i5, i1, i12
  }
}
