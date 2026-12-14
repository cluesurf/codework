fn total_chars(words : Array[String]) -> Int {
  let mut total = 0
  for word in words {
    total += word.length()
  }
  total
}

fn main {
  println("\{total_chars(["ant", "bear", "cat"])} \{total_chars([])}")
}
