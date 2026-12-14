fn main() {
    let is_ready: bool = true;
    let has_error: bool = false;
    let can_proceed = is_ready && !has_error;
    let blocked = !is_ready || has_error || (3 > 5);
    // `if 1 {}` is rejected at compile time (E0308): Rust requires `bool`, never integers.
    assert!(can_proceed);
    assert!(!blocked);
    println!("can_proceed={can_proceed} blocked={blocked}");
}
