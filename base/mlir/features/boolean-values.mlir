// Strict i1 boolean flags; passing an i32 where i1 is required fails verification
module {
  func.func @check_flags() -> (i1, i1) {
    %is_ready = arith.constant true
    %has_error = arith.constant false
    %true = arith.constant true
    %not_error = arith.xori %has_error, %true : i1
    %not_ready = arith.xori %is_ready, %true : i1
    %can_run = arith.andi %is_ready, %not_error : i1
    %failed = arith.ori %not_ready, %has_error : i1
    return %can_run, %failed : i1, i1
  }
}
