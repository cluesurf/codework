use vstd::prelude::*;

verus! {

pub fn find_city(code: &str) -> (city: Option<&'static str>) {
    match code {
        "BKY" => Some("Berkeley"),
        _ => None,
    }
}

pub fn city_or_unknown(code: &str) -> (name: &'static str) {
    match find_city(code) {
        Some(city) => city,
        None => "unknown",
    }
}

} // verus!

fn main() {
    assert_eq!(city_or_unknown("BKY"), "Berkeley");
    assert_eq!(city_or_unknown("ZZZ"), "unknown");
}
