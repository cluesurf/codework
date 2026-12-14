fn main() {
    let port: u16 = 8080;
    let next_port = port + 1;

    // Reassigning an immutable binding is rejected at compile time:
    // port = 9090;
    assert_eq!(port, 8080);
    assert_eq!(next_port, 8081);
}
