fn sum_slice(slice: &[int]) -> int {
    let mut total: int = 0;
    for value in slice {
        total = total + value;
    }
    return total;
}

fn main() {
    let mut values = [10, 20, 30];
    let total = sum_slice(&values);
    values.push(total);
    print((total, values.len()));
}
