fn main() -> i32 {
  let small: i8 = 127;
  let port: u16 = 65535;
  let counter: i64 = 1000000000000;
  let sizes: i32 = sizeof(small) + sizeof(port) + sizeof(counter);
  // 1 + 2 + 8 == 11 bytes total
  return sizes;
}
