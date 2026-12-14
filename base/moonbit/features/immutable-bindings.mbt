fn main {
  let port = 8080
  let next_port = port + 1
  // port = 9090 // compile error: cannot assign to immutable variable `port`
  println("\{port} \{next_port}")
}
