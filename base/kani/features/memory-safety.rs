fn sum_slice(values: &[i32]) -> i32 {
    let mut total = 0;
    for &value in values {
        total += value;
    }
    total
}

#[kani::proof]
#[kani::unwind(5)]
fn verify_memory_safety() {
    let mut numbers = vec![2, 4, 6];
    let total = sum_slice(&numbers);
    assert_eq!(total, 12);

    numbers.push(8);
    assert_eq!(numbers.len(), 4);
}
