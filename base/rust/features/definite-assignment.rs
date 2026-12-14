fn classify_score(score: i32) -> &'static str {
    let status;
    if score >= 50 {
        status = "high";
    } else {
        status = "low";
    }
    // Omitting the else assignment triggers compile error E0381 before reading `status`.
    status
}

fn main() {
    assert_eq!(classify_score(72), "high");
    assert_eq!(classify_score(30), "low");
    println!("{} {}", classify_score(72), classify_score(30));
}
