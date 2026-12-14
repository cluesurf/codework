#[kani::proof]
fn verify_string_literals() {
    let greeting = "Hello, \"world\"\n";
    assert_eq!(greeting.len(), 15);
    assert!(greeting.starts_with("Hello, \""));
    assert!(greeting.ends_with('\n'));
}
