fn classify(temperature: i32) -> &'static str {
    let tier = if temperature >= 30 {
        "hot"
    } else if temperature >= 15 {
        "mild"
    } else {
        "cold"
    };
    tier
}

#[kani::proof]
fn verify_conditional_expressions() {
    assert_eq!(classify(32), "hot");
    assert_eq!(classify(20), "mild");
    assert_eq!(classify(5), "cold");

    let temperature: i32 = kani::any();
    assert_eq!(classify(temperature) == "hot", temperature >= 30);
}
