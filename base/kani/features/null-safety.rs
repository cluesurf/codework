fn find_city(code: &str) -> Option<&'static str> {
    match code {
        "BKY" => Some("Berkeley"),
        _ => None,
    }
}

fn city_or_unknown(code: &str) -> &'static str {
    find_city(code).unwrap_or("unknown")
}

#[kani::proof]
fn verify_null_safety() {
    assert_eq!(city_or_unknown("BKY"), "Berkeley");
    assert_eq!(city_or_unknown("ZZZ"), "unknown");
}
