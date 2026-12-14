fn halvings(n : Int) -> Int {
  let mut current = n
  let mut count = 0
  while current > 1 {
    current = current / 2
    count += 1
  }
  count
}

fn main {
  println("\{halvings(16)} \{halvings(1)}")
}
