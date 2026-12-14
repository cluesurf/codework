fn sum_even_range(start: i32, end: i32, step: usize) -> i32 {
    (start..=end).step_by(step).sum()
}

#[kani::proof]
#[kani::unwind(7)]
fn verify_ranges() {
    assert_eq!(sum_even_range(2, 10, 2), 30);
}
