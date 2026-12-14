use vstd::prelude::*;

verus! {

pub fn is_weekend(day: &str) -> (weekend: bool) {
    match day {
        "Sat" | "Sun" => true,
        _ => false,
    }
}

} // verus!

fn main() {
    assert!(is_weekend("Sat"));
    assert!(is_weekend("Sun"));
    assert!(!is_weekend("Mon"));
}
