use std::ops::{Add, Mul};

// Operator traits allow prefix operator-before-operand application with no precedence ambiguity.
fn compute_scaled(first: i32, second: i32, factor: i32) -> i32 {
    Mul::mul(Add::add(first, second), factor)
}

#[kani::proof]
fn verify_compute_scaled() {
    assert_eq!(compute_scaled(3, 4, 5), 35);
    assert_eq!(compute_scaled(2, 6, 3), 24);

    let first: i32 = kani::any();
    let second: i32 = kani::any();
    let factor: i32 = kani::any();
    kani::assume((-1_000..=1_000).contains(&first));
    kani::assume((-1_000..=1_000).contains(&second));
    kani::assume((-1_000..=1_000).contains(&factor));
    assert_eq!(compute_scaled(first, second, factor), (first + second) * factor);
}
