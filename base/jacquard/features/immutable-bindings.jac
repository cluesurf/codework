compute-ports() = {
  let port = 8080
  let nextPort = port + 1
  -- Reassigning port = 9090 is rejected at compile time
  (port, nextPort)
}
