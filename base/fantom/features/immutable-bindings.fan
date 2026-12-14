const class ServerConfig {
  const Int port := 8080
}

class ImmutableBindings {
  static Void main() {
    config := ServerConfig()
    nextPort := config.port + 1
    // config.port = 9090 // compile error: cannot set const field
    echo(nextPort)
  }
}
