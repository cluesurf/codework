fn find_city(code: &str) -> Option<&'static str> {
    match code {
        "BKY" => Some("Berkeley"),
        _ => None,
    }
}

fn city_or_unknown(code: &str) -> &'static str {
    find_city(code).unwrap_or("unknown")
}

fn main() {
    println!("{}", city_or_unknown("BKY"));
    println!("{}", city_or_unknown("ZZZ"));
}
