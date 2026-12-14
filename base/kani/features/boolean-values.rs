#[kani::proof]
fn verify_boolean_values() {
    let is_ready: bool = true;
    let has_error: bool = false;
    // `if 1 {}` fails at compile time because integers do not coerce to `bool`.

    assert!(is_ready && !has_error);
    assert!(!(!is_ready || has_error));
    assert!(!(false || (3 > 5)));
}
