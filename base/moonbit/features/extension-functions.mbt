fn String::words(self : String) -> Array[String] {
  self.split(" ").map(fn(part) { part.to_string() }).collect()
}

fn main {
  let list = "alpha beta gamma".words()
  println("\{list.length()} \{list}")
}
