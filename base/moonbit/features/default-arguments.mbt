fn greet(name : String, punctuation? : String = "!") -> String {
  "Hello, \{name}\{punctuation}"
}

fn main {
  println(greet("Ada"))
  println(greet("Ada", punctuation="?"))
}
