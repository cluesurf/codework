fn record_sign(n: i32, log: *mut [str]) -> void {
  if n > 0 {
    push(log, "pos");
  } else if n == 0 {
    push(log, "zero");
  } else {
    push(log, "neg");
  }
}

fn main() -> i32 {
  let mut entries: [str] = [];
  record_sign(7, &mut entries);
  record_sign(0, &mut entries);
  record_sign(-2, &mut entries);
  return 0;
}
