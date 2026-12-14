fn classify_score(score: i32) -> &'static str {
    match score {
        100 => "perfect",
        80..=99 => "strong",
        60..=79 => "passing",
        _ => "retry",
    }
}

#[kani::proof]
fn verify_pattern_matching() {
    assert_eq!(classify_score(100), "perfect");
    assert_eq!(classify_score(88), "strong");
    assert_eq!(classify_score(65), "passing");
    assert_eq!(classify_score(42), "retry");

    let score: i32 = kani::any();
    kani::assume((80..=99).contains(&score));
    assert_eq!(classify_score(score), "strong");
}
