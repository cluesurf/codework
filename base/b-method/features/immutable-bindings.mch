MACHINE PortConfig
CONSTANTS port, nextPort
PROPERTIES
  port : NAT &
  port = 8080 &
  nextPort = port + 1
OPERATIONS
  p <-- readNextPort =
  BEGIN
    // Constants cannot be reassigned (port := 9090 is rejected statically)
    p := nextPort
  END
END
