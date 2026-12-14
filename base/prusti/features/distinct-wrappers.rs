struct Celsius(f64);
struct Fahrenheit(f64);

fn is_boiling(temperature: Celsius) -> bool {
    temperature.0 >= 100.0
}

fn main() {
    let water = Celsius(100.0);
    let other = Fahrenheit(100.0);
    // Passing `100.0` or `Fahrenheit(100.0)` to `is_boiling` fails type checking.
    assert!(is_boiling(water));
    assert_eq!(other.0, 100.0);
}
