fn classify_score(score: i32) -> &'static str {
    let status;
    if score >= 50 {
        status = "high";
    } else {
        status = "low";
    }
    // Omitting the `else` branch triggers compile-time error E0381
    // because `status` would be possibly uninitialized here.
    status
}

fn main() {
    assert_eq!(classify_score(72), "high");
    assert_eq!(classify_score(30), "low");
}
