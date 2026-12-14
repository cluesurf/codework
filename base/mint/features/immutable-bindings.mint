module ServerConfig {
  fun nextAvailablePort : Number {
    let port = 8080
    let nextPort = port + 1
    // Reassigning `port = 9090` is a compile-time error in Mint.
    nextPort
  }
}
