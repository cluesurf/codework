fn sumOfSquares() -> Int {
  let mut total: Int = 0;
  for i in 1..=5 step 1 {
    total = total + i * i;
  }
  return total; // 55
}

let answer = sumOfSquares();
