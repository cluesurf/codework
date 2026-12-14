fn odd_square_sum(values: &[i32]) -> i32 {
    values
        .iter()
        .copied()
        .filter(|value| value % 2 != 0)
        .map(|value| value * value)
        .sum()
}

fn main() {
    assert_eq!(odd_square_sum(&[1, 2, 3, 4, 5]), 35);
}
