fn find_city(code: str<3>) -> Option<[u8]> {
    if code == "BKY" {
        Option::some("Berkeley".as_bytes().as_slice())
    } else {
        Option::none()
    }
}

fn city_or_unknown(code: str<3>) -> [u8] {
    find_city(code).unwrap_or("unknown".as_bytes().as_slice())
}

#[test]
fn test_null_safety() {
    assert_eq(city_or_unknown("BKY"), "Berkeley".as_bytes().as_slice());
    assert_eq(city_or_unknown("ZZZ"), "unknown".as_bytes().as_slice());
}
