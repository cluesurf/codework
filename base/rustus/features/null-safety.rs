fn find_city(code: &str) -> Option<&'static str> {
    match code {
        "BKY" => Some("Berkeley"),
        _ => None,
    }
}

fn main() {
    let found = find_city("BKY").unwrap_or("unknown");
    let missing = find_city("ZZZ").unwrap_or("unknown");
    assert_eq!(found, "Berkeley");
    assert_eq!(missing, "unknown");
}
