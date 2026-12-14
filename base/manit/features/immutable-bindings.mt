fn server_ports() -> (int, int) {
    let port = 8080;
    let next_port = port + 1;
    // port = 9090; // compile error: cannot assign to immutable binding
    return (port, next_port);
}
