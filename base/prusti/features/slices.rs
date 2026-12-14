fn sum_slice(values: &[i32]) -> i32 {
    values.iter().sum()
}

fn main() {
    let items = [10, 20, 30, 40, 50];
    let middle = &items[1..4];
    assert_eq!(sum_slice(middle), 90);
}
