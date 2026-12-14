/// Doubles an integer value.
///
/// * `n` - signed integer input to scale
/// * Returns `2 * n`
pub fn double(n: i32) -> i32 {
    n * 2
}

#[test]
fn test_double() {
    assert_eq(double(6), 12);
}
