fn main() -> i32 {
  let values = [1, 2, 3];
  let mut total = 0;
  for item in values {
    let doubled = item * 2;
    total += doubled;
  }
  return total;
}
