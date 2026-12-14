fn classify_temp(temp: i32) -> &'static str {
    let tier = if temp >= 30 {
        "hot"
    } else if temp >= 15 {
        "mild"
    } else {
        "cold"
    };
    tier
}

fn main() {
    assert_eq!(classify_temp(32), "hot");
    assert_eq!(classify_temp(20), "mild");
    assert_eq!(classify_temp(5), "cold");
}
