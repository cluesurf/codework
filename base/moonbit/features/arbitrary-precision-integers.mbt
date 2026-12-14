fn pow_big(base : BigInt, exponent : Int) -> BigInt {
  let mut acc = 1N
  for i = 0; i < exponent; i = i + 1 {
    acc = acc * base
  }
  acc
}

fn factorial_big(n : Int) -> BigInt {
  let mut acc = 1N
  for i = 2; i <= n; i = i + 1 {
    acc = acc * BigInt::from_int(i)
  }
  acc
}

fn main {
  println(pow_big(2N, 100))
  println(factorial_big(30))
}
