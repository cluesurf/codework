library "constant_declarations";

let MaxRetries:! i32 = 3;

fn TotalAttempts(extra: i32) -> i32 {
  return MaxRetries + extra;
}

fn VerifyConstant() -> i32 {
  return TotalAttempts(2);
}
