#[kani::proof]
fn verify_irrefutable_patterns() {
    let pair = (2, 5);
    let (x, y) = pair;
    assert_eq!((x, y), (2, 5));

    let optional: Option<i32> = Some(9);
    // `let Some(value) = optional;` is rejected at compile time (E0005: refutable pattern).
    assert_eq!(optional, Some(9));
}
