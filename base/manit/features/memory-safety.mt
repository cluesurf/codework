fn sum_slice(values: &[int]) -> int {
    let mut total = 0;
    for item in values {
        total = total + item;
    }
    return total;
}

fn main() {
    let mut data: [int] = [4, 8, 12];
    let before = sum_slice(&data);
    data.push(6);
    let after = sum_slice(&data);
}
