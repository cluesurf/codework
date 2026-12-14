fn sum_snapshot(values: @Array<u32>) -> u32 {
    let mut total: u32 = 0;
    let mut index: usize = 0;
    while index < values.len() {
        total += *values.at(index);
        index += 1;
    };
    total
}

fn main() {
    let mut numbers = array![2_u32, 4, 6];
    let sum = sum_snapshot(@numbers);
    assert_eq!(sum, 12);

    numbers.append(8);
    assert_eq!(numbers.len(), 4);
}
