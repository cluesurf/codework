fn update_score() -> u32 {
    let mut score: u32 = 10;
    score = score + 15;
    assert_eq(score, 25);
    score = 40;
    score
}

#[test]
fn test_variable_assignment() {
    assert_eq(update_score(), 40);
}
