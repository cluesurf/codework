fn classify_score(score: i32) -> &'static str {
    let status: &str;
    if score >= 50 {
        status = "high";
    } else {
        // Omitting this assignment fails compilation with E0381 (uninitialized binding).
        status = "low";
    }
    status
}

#[kani::proof]
fn verify_definite_assignment() {
    assert_eq!(classify_score(72), "high");
    assert_eq!(classify_score(30), "low");
    let score: i32 = kani::any();
    assert_eq!(classify_score(score) == "high", score >= 50);
}
