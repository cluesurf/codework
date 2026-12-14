fn classify_score(score: u32) -> &'static str {
    match score {
        100 => "perfect",
        80..=99 => "strong",
        60..=79 => "passing",
        _ => "retry",
    }
}

fn main() {
    for score in [100, 88, 65, 42] {
        println!("{score} -> {}", classify_score(score));
    }
}
