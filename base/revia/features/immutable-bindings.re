re 0.1 compact
unit @immutability

fn @server_ports() -> (int, int) {
  %port = 8080
  %next_port = %port + 1
  // Reassigning immutable %port = 9090 is rejected at compile time.
  return (%port, %next_port)
}
