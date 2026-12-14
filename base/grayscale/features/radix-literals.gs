fn main() -> i32 {
  let binVal: i32 = 0b101010;
  let octVal: i32 = 0o52;
  let hexVal: i32 = 0x2A;
  if binVal == 42 && octVal == 42 && hexVal == 42 {
    return 0;
  }
  return 1;
}
