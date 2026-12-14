// Double an integer operand and return 2 * n
module {
  func.func @double_value(%n: i32) -> i32 {
    %c2 = arith.constant 2 : i32
    %result = arith.muli %n, %c2 : i32
    return %result : i32 // returns the input multiplied by 2
  }
}
