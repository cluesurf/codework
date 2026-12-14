// Every SSA value (%) is assigned exactly once in its scope
module {
  func.func @single_assignment() -> i1 {
    %answer = arith.constant 42 : i32
    %expected = arith.constant 42 : i32
    %matches = arith.cmpi eq, %answer, %expected : i32
    // Redefining `%answer = arith.constant 99 : i32` fails verification:
    // error: redefinition of SSA value '%answer'
    return %matches : i1
  }
}
