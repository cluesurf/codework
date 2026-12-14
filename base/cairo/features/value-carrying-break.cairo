fn first_doubled_over_ten(numbers: Span<u32>) -> u32 {
    let mut index: usize = 0;
    let doubled = loop {
        if index >= numbers.len() {
            break 0_u32;
        }
        let current = *numbers.at(index);
        if current > 10 {
            break current * 2;
        }
        index += 1;
    };
    doubled
}

fn main() {
    assert_eq!(first_doubled_over_ten(array![3, 7, 12, 19].span()), 24);
    assert_eq!(first_doubled_over_ten(array![1, 2, 11].span()), 22);
}
