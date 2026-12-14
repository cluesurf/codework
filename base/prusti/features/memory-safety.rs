fn sum_slice(values: &[i32]) -> i32 {
    values.iter().sum()
}

fn main() {
    let mut values = vec![2, 4, 6];
    let total = sum_slice(&values);
    assert_eq!(total, 12);
    values.push(8);
    assert_eq!(values.len(), 4);
}
