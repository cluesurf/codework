export function computeNextPort(): i32 {
  const port: i32 = 8080;
  const nextPort: i32 = port + 1;
  // Compile error: cannot reassign immutable const binding `port`.
  // port = 9090;
  return nextPort;
}

assert(computeNextPort() == 8081);
