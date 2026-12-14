fn parity_label(number: i32) -> &'static str {
    match number.unsigned_abs() % 2 {
        0 => "even",
        1 => "odd",
        _ => unreachable!(),
    }
}

#[kani::proof]
fn verify_unreachable_is_dead() {
    assert_eq!(parity_label(4), "even");
    assert_eq!(parity_label(7), "odd");

    // Kani proves `unreachable!()` can never be reached for any 32-bit integer.
    let number: i32 = kani::any();
    let label = parity_label(number);
    assert!(label == "even" || label == "odd");
}
