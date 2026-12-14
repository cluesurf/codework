#[test]
fn test_string_literals() {
    let greeting: str<15> = "Hello, \"world\"\n";
    let bytes = greeting.as_bytes();

    assert_eq(bytes.len(), 15);
    assert_eq(bytes[7], 34); // '"'
    assert_eq(bytes[13], 34); // '"'
    assert_eq(bytes[14], 10); // '\n'
}
