use prusti_contracts::*;

#[ensures(result == 40)]
fn final_score() -> i32 {
    let mut score = 10;
    score = score + 15;
    assert_eq!(score, 25);
    score = 40;
    score
}

fn main() {
    assert_eq!(final_score(), 40);
}
