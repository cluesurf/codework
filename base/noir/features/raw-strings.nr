#[test]
fn test_raw_strings() {
    let raw_path: str<22> = r"C:\users\ada\notes.txt";
    let escaped_path: str<22> = "C:\\users\\ada\\notes.txt";
    assert_eq(raw_path, escaped_path);
}
