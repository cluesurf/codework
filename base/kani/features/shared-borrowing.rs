#[kani::proof]
fn verify_shared_borrowing() {
    let mut score = 10;
    let reference_a = &score;
    let reference_b = &score;
    // Assigning `score = 20;` here fails compilation (E0506) while shared borrows are live.
    let combined = *reference_a + *reference_b;
    assert_eq!(combined, 20);

    score = 20;
    assert_eq!(score, 20);
}
