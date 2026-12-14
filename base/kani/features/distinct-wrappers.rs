struct Celsius(f64);
struct Fahrenheit(f64);

fn is_boiling(temperature: Celsius) -> bool {
    temperature.0 >= 100.0
}

#[kani::proof]
fn verify_distinct_wrappers() {
    let boiling = Celsius(100.0);
    let other = Fahrenheit(100.0);
    // is_boiling(other) and is_boiling(100.0) are rejected at compile time (E0308).
    assert!(is_boiling(boiling));
    assert!(!is_boiling(Celsius(99.5)));
    assert_eq!(other.0, 100.0);
}
