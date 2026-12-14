fn sumPositive() -> i32 {
  let items: [i32; 5] = [3, -1, 4, -2, 5];
  let mut total: i32 = 0;
  for item in items {
    if item < 0 {
      continue;
    }
    total = total + item;
  }
  return total;
}

fn main() -> i32 {
  return sumPositive();
}
