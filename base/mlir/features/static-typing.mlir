// Explicit static operand and result types checked by the MLIR verifier
module {
  func.func @line_total(%unit_price: i64, %quantity: i64) -> i64 {
    %total = arith.muli %unit_price, %quantity : i64
    return %total : i64
  }

  func.func @main() -> i64 {
    %price = arith.constant 15 : i64
    %qty = arith.constant 3 : i64
    %res = func.call @line_total(%price, %qty) : (i64, i64) -> i64
    return %res : i64
  }
}
