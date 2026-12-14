fn positive_ratio(numerator: i32, denominator: i32) -> i32 {
    assert!(denominator > 0, "denominator must be positive");
    numerator / denominator
}

#[kani::proof]
fn verify_positive_ratio() {
    assert_eq!(positive_ratio(10, 2), 5);
    let numerator: i32 = kani::any();
    let denominator: i32 = kani::any();
    kani::assume(denominator > 0);
    let _ = positive_ratio(numerator, denominator);
}

#[kani::proof]
#[kani::should_panic]
fn verify_zero_denominator_traps() {
    let _ = positive_ratio(10, 0);
}
