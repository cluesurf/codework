// Return both quotient (3) and remainder (2) directly from one function call
module {
  func.func @divmod(%dividend: i32, %divisor: i32) -> (i32, i32) {
    %quot = arith.divsi %dividend, %divisor : i32
    %rem = arith.remsi %dividend, %divisor : i32
    return %quot, %rem : i32, i32
  }

  func.func @main() -> (i32, i32) {
    %c17 = arith.constant 17 : i32
    %c5 = arith.constant 5 : i32
    %q, %r = func.call @divmod(%c17, %c5) : (i32, i32) -> (i32, i32)
    return %q, %r : i32, i32
  }
}
