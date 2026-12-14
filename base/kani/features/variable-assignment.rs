fn update_score() -> i32 {
    let mut score = 10;
    score = score + 15;
    assert_eq!(score, 25);
    score = 40;
    score
}

#[kani::proof]
fn verify_variable_assignment() {
    assert_eq!(update_score(), 40);
}
