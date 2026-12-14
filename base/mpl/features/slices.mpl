fn sumRange(values: &[Int]) -> Int {
  let mut total: Int = 0;
  for item in values {
    total = total + item;
  }
  return total;
}

let data: [Int] = [10, 20, 30, 40, 50];
let middle: &[Int] = &data[1..4]; // zero-copy view of [20, 30, 40]
let total: Int = sumRange(middle); // 90
