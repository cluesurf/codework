fn update_score() -> i32 {
    let mut score = 10;
    score = score + 15;
    assert_eq!(score, 25);
    score = 40;
    score
}

fn main() {
    let final_score = update_score();
    assert_eq!(final_score, 40);
    println!("{final_score}");
}
