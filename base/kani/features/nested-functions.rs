fn hypotenuse(width: f64, height: f64) -> f64 {
    fn square(value: f64) -> f64 {
        value * value
    }
    (square(width) + square(height)).sqrt()
}

#[kani::proof]
fn verify_nested_functions() {
    assert_eq!(hypotenuse(3.0, 4.0), 5.0);
    assert_eq!(hypotenuse(5.0, 12.0), 13.0);
}
