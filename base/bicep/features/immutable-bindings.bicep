var port = 8080
var nextPort = port + 1
// Reassigning port = 9090 is rejected at compile time

output ports object = {
  port: port
  nextPort: nextPort
}
