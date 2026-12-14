use prusti_contracts::*;

// Multiplies an integer by two while preserving arithmetic bounds.
#[pure]
#[requires(-1_000_000 <= n && n <= 1_000_000)]
#[ensures(result == 2 * n)]
fn double_value(n: i32) -> i32 {
    2 * n // scale input by a factor of two
}

fn main() {
    assert_eq!(double_value(6), 12);
    assert_eq!(double_value(-3), -6);
}
