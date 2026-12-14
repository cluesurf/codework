fn main() {
    let is_ready: bool = true;
    let has_error: bool = false;
    assert!(is_ready && !has_error);
    assert!(!(!is_ready || has_error));
    // if 1 {} // compile error: mismatched types, expected `bool`, found integer
}
