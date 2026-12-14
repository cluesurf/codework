// Narrowing a binding to a literal type locks its value at compile time.
function nextFromFixedPort() -> int {
  let port: 8080 = 8080;
  let nextPort = port + 1;
  // Reassigning `port = 9090` is rejected statically by the type checker.
  nextPort
}

function main() -> void {
  log.info(nextFromFixedPort());
}
