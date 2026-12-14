fn main() {
    let port = 8080;
    let next_port = port + 1;
    // Assigning `port = 9090;` is rejected at compile time (E0384: cannot assign twice to immutable variable).
    assert_eq!(next_port, 8081);
}
