use prusti_contracts::*;
use std::ops::{Add, Mul};

#[pure]
#[requires(-1_000 <= a && a <= 1_000 && -1_000 <= b && b <= 1_000 && -1_000 <= c && c <= 1_000)]
#[ensures(result == (a + b) * c)]
fn compute_scaled(a: i32, b: i32, c: i32) -> i32 {
    Mul::mul(Add::add(a, b), c)
}

fn main() {
    assert_eq!(compute_scaled(3, 4, 5), 35);
    assert_eq!(compute_scaled(2, 6, 3), 24);
}
