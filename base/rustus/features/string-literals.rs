fn main() {
    let greeting = "Hello, \"world\"\n";
    assert!(greeting.starts_with("Hello"));
    assert!(greeting.contains("\"world\""));
    assert!(greeting.ends_with('\n'));
    assert_eq!(greeting.len(), 15);
}
