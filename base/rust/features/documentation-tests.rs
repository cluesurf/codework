// Run executable documentation examples: cargo test --doc

/// Doubles an integer value.
///
/// ```
/// assert_eq!(math_pkg::double(4), 8);
/// ```
pub fn double(n: i32) -> i32 {
    n * 2
}

fn main() {
    println!("{}", double(4));
}
