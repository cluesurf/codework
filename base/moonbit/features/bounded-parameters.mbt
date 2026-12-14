struct Token {}

fn[T : Compare] largest(first : T, second : T) -> T {
  if first >= second {
    first
  } else {
    second
  }
}

fn main {
  println("\{largest(7, 12)} \{largest("apple", "pear")}")
  let _token = Token::{}
  // largest(_token, _token) // compile error: Token does not implement Compare
}
