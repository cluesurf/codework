fn update_score() -> u32 {
    let mut score: u32 = 10;
    score = score + 15;
    assert_eq!(score, 25);
    score = 40;
    score
}

fn main() {
    assert_eq!(update_score(), 40);
}
