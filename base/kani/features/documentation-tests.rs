// Run embedded documentation tests with `cargo test --doc`.

/// Doubles an integer value.
///
/// ```
/// assert_eq!(math_pkg::double(4), 8);
/// ```
pub fn double(value: i32) -> i32 {
    value * 2
}

#[kani::proof]
fn verify_double_doc_example() {
    assert_eq!(double(4), 8);
}
