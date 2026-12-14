fn main() -> i32 {
  let port: i32 = 8080;
  let nextPort: i32 = port + 1;
  // Reassigning `port = 9090;` is rejected because `let` bindings are immutable.
  return nextPort;
}
