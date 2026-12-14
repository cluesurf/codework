fn main() -> i32 {
  let total: i32 = 10;
  let mut innerTotal: i32 = 0;
  {
    let total: i32 = 25;
    innerTotal = total;
  }
  // innerTotal is 25 and outer total remains 10
  return innerTotal + total;
}
