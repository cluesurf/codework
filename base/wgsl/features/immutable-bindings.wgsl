fn computePort() -> u32 {
    let port: u32 = 8080u;
    let nextPort: u32 = port + 1u;
    // port = 9090u; // Compile-time error: cannot assign to let binding
    return nextPort;
}
