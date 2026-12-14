fn first_doubled_over_ten(numbers: &[i32]) -> i32 {
    let mut index = 0;
    loop {
        if index >= numbers.len() {
            break 0;
        }
        if numbers[index] > 10 {
            break numbers[index] * 2;
        }
        index += 1;
    }
}

#[kani::proof]
#[kani::unwind(6)]
fn verify_value_carrying_break() {
    assert_eq!(first_doubled_over_ten(&[3, 7, 12, 19]), 24);
    assert_eq!(first_doubled_over_ten(&[1, 2, 11]), 22);
}
