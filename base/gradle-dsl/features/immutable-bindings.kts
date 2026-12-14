val port = 8080
val nextPort = port + 1

// Reassignment is rejected at compile time:
// port = 9090 // error: 'val' cannot be reassigned

println(nextPort)
