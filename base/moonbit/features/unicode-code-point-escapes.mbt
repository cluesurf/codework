fn main {
  let badge = "\u{03BB} \u{1F680}"
  let scalars : Array[Int] = []
  for ch in badge {
    scalars.push(ch.to_int())
  }
  println("\{badge} \{scalars}")
}
