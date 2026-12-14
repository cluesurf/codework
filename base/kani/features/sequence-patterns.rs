fn ends_sum(items: &[i32]) -> i32 {
    match items {
        [first, _middle @ .., last] => first + last,
        [only] => *only,
        [] => 0,
    }
}

#[kani::proof]
fn verify_sequence_patterns() {
    assert_eq!(ends_sum(&[10, 20, 30, 5]), 15);
    assert_eq!(ends_sum(&[9]), 9);
    assert_eq!(ends_sum(&[]), 0);
}
