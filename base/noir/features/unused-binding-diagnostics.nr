// Leaving `extra` unread emits a compiler unused-variable warning in Noir.
// Prefixing with `_` or discarding with `let _ = extra;` silences it cleanly.
fn compute_area(width: u32, height: u32) -> u32 {
    let extra = width + height;
    let _ = extra;
    width * height
}

#[test]
fn test_unused_binding_diagnostics() {
    assert_eq(compute_area(6, 7), 42);
}
