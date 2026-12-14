fn main() {
    let is_ready: bool = true;
    let has_error: bool = false;
    assert!(is_ready && !has_error);
    assert!(!(!is_ready || has_error));
    assert!(!(false || (3 > 5)));
    // Using an integer directly in `if 1 {}` is rejected at compile time (E0308).
}
