fn parity(number: i32) -> &'static str {
    let label = if number % 2 == 0 { "even" } else { "odd" };
    label
}

#[kani::proof]
fn verify_parity() {
    assert_eq!(parity(4), "even");
    assert_eq!(parity(7), "odd");

    let number: i32 = kani::any();
    let label = parity(number);
    assert!(label == "even" || label == "odd");
}
