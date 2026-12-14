fn odd_square_sum(items: &[i32]) -> i32 {
    items
        .iter()
        .copied()
        .filter(|value| value % 2 != 0)
        .map(|value| value * value)
        .sum()
}

#[kani::proof]
#[kani::unwind(7)]
fn verify_iterators() {
    assert_eq!(odd_square_sum(&[1, 2, 3, 4, 5]), 35);
}
