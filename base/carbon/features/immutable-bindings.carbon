library "immutable_bindings";

fn NextPort() -> i32 {
  let port: i32 = 8080;
  let next_port: i32 = port + 1;
  // Reassigning `port = 9090;` is rejected at compile time because `let` is immutable.
  return next_port;
}
