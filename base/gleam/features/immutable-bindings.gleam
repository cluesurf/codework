pub fn next_port() -> #(Int, Int) {
  let port = 8080
  let next = port + 1
  // Reassigning `port = 9090` is a compile-time error in Gleam:
  // all bindings are immutable with no mutable variable form.
  #(port, next)
}
