fn classify_score(score: u32) -> ByteArray {
    match score {
        100 => "perfect",
        _ => match (score >= 80 && score <= 99, score >= 60 && score <= 79) {
            (true, _) => "strong",
            (_, true) => "passing",
            _ => "retry",
        },
    }
}

fn main() {
    assert_eq!(classify_score(100), "perfect");
    assert_eq!(classify_score(88), "strong");
    assert_eq!(classify_score(65), "passing");
    assert_eq!(classify_score(42), "retry");
}
