#[kani::proof]
fn verify_raw_strings() {
    let raw_path = r"C:\users\ada\notes.txt";
    let escaped_path = "C:\\users\\ada\\notes.txt";
    assert_eq!(raw_path, escaped_path);
    assert_eq!(raw_path.len(), 22);
}
