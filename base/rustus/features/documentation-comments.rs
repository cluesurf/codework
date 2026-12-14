/// Doubles the supplied integer value.
///
/// # Arguments
/// * `n` - The signed integer to double.
///
/// # Returns
/// The product `n * 2`.
#[rustus::compile]
pub fn double(n: i64) -> i64 {
    n * 2
}

fn main() {
    assert_eq!(double(6), 12);
}
