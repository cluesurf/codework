fn classify_score(score: i32) -> &'static str {
    match score {
        100 => "perfect",
        80..=99 => "strong",
        60..=79 => "passing",
        _ => "retry",
    }
}

fn main() {
    assert_eq!(classify_score(100), "perfect");
    assert_eq!(classify_score(88), "strong");
    assert_eq!(classify_score(65), "passing");
    assert_eq!(classify_score(42), "retry");
}
