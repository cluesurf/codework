fn main() {
    let port = 8080;
    let next_port = port + 1;
    // port = 9090; // compile error: cannot assign twice to immutable variable `port`
    assert_eq!(port, 8080);
    assert_eq!(next_port, 8081);
}
