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

fn main() {
    assert_eq!(classify(32), "hot");
    assert_eq!(classify(20), "mild");
    assert_eq!(classify(5), "cold");
}
