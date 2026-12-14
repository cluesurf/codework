fn main() {
    let greeting = "Hello, \"world\"\n";
    assert_eq!(greeting.len(), 15);
    assert!(greeting.ends_with('\n'));
    assert!(greeting.contains("\"world\""));
    print!("{greeting}");
}
