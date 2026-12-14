fn check_greeting() -> bool {
    let greeting: str = "Hello, \"world\"\n";
    let bytes = greeting.bytes();
    return bytes.len() == 15 && bytes[14] == 10;
}
