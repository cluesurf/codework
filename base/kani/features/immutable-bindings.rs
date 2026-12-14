#[kani::proof]
fn verify_immutable_bindings() {
    let port: u16 = 8080;
    let next_port = port + 1;
    // port = 9090; // compile error (E0384): cannot mutate immutable binding `port`

    assert_eq!(port, 8080);
    assert_eq!(next_port, 8081);
}
