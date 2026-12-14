fn main() {
    let port: int = 8080;
    let next_port: int = port + 1;
    // Reassigning an immutable binding is rejected at compile time:
    // port = 9090;
    print(port);
    print(next_port);
}
