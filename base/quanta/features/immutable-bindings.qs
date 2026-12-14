contract ServerConfig {
  entry check_port() {
    let port: u16 = 8080;
    let nextPort: u16 = port + 1;
    guard nextPort == 8081;
    // port = 9090; fails compilation because let bindings are immutable
    emit PortVerified(port, nextPort);
  }

  event PortVerified(port: u16, next_port: u16);
}
