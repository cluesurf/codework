// Run embedded documentation tests with: cargo test --doc

/// Returns twice the input integer.
///
/// ```rust
/// assert_eq!(double(4), 8);
/// ```
pub fn double(n: i32) -> i32 {
    n * 2
}

fn main() {
    assert_eq!(double(4), 8);
}
