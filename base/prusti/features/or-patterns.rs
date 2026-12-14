fn is_weekend(day: &str) -> bool {
    match day {
        "Sat" | "Sun" => true,
        _ => false,
    }
}

fn main() {
    assert!(is_weekend("Sat"));
    assert!(is_weekend("Sun"));
    assert!(!is_weekend("Mon"));
}
