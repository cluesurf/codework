// Checked exception declared in the RPC method signature
exception InvalidPortException {
  1: required string rawText,
  2: required string message,
}

service PortService {
  i32 readPort(1: required string text)
    throws (1: InvalidPortException err),
}
