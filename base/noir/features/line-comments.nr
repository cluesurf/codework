// Returns twice the given signed integer.
fn double_value(n: i32) -> i32 {
    2 * n // multiply the input by 2
}

#[test]
fn test_double_value() {
    assert_eq(double_value(6), 12);
    assert_eq(double_value(-3), -6);
}
