fn find_city(code: ByteArray) -> Option<ByteArray> {
    if code == "BKY" {
        Option::Some("Berkeley")
    } else {
        Option::None
    }
}

fn city_or_unknown(code: ByteArray) -> ByteArray {
    match find_city(code) {
        Option::Some(city) => city,
        Option::None => "unknown",
    }
}

fn main() {
    assert_eq!(city_or_unknown("BKY"), "Berkeley");
    assert_eq!(city_or_unknown("ZZZ"), "unknown");
}
