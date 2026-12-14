fn parity(n : Int) -> String {
  let label = if n % 2 == 0 {
    "even"
  } else {
    "odd"
  }
  label
}

fn main {
  println("\{parity(4)} \{parity(7)}")
}
