fn filterHeader(header: &[Int; 8]) -> Bool {
  let mut checksum: Int = 0;
  for i in 0..8 {
    checksum = checksum + header[i];
  }
  return checksum % 2 == 0;
}
// Unbounded loops such as `while x != 0 { ... }` are rejected statically.
