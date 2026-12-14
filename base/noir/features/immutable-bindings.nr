#[test]
fn test_immutable_bindings() {
    let port: u16 = 8080;
    let next_port: u16 = port + 1;
    // port = 9090; // compile error: cannot assign to immutable variable `port`

    assert_eq(port, 8080);
    assert_eq(next_port, 8081);
}
