fn halvings(mut n: i32) -> i32 {
  let mut steps: i32 = 0;
  while n > 1 {
    n = n / 2;
    steps = steps + 1;
  }
  return steps;
}

fn main() -> i32 {
  let zeroSteps: i32 = halvings(1);
  let threeSteps: i32 = halvings(8);
  return zeroSteps + threeSteps;
}
