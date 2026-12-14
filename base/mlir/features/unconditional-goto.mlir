// Unconditional branch (cf.br) to a shared ^cleanup block when either step fails
module {
  func.func @process(%ok1: i1, %ok2: i1) -> i32 {
    %err1 = arith.constant 1 : i32
    %err2 = arith.constant 2 : i32
    %done = arith.constant 0 : i32
    cf.cond_br %ok1, ^step2, ^fail1
  ^fail1:
    cf.br ^cleanup(%err1 : i32)
  ^step2:
    cf.cond_br %ok2, ^success, ^fail2
  ^fail2:
    cf.br ^cleanup(%err2 : i32)
  ^success:
    cf.br ^cleanup(%done : i32)
  ^cleanup(%status: i32):
    return %status : i32
  }
}
