fn[A, B, C] middle(triple : (A, B, C)) -> B {
  match triple {
    (_, y, _) => y
  }
}

fn main {
  println("\{middle((1, 42, 9))} \{middle(("a", "b", "c"))}")
}
