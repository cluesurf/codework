fn sum_span(values: &[i32]) -> i32 {
    let mut total = 0;
    for &value in values {
        total += value;
    }
    total
}

#[kani::proof]
#[kani::unwind(5)]
fn verify_zero_copy_slices() {
    let data = [10, 20, 30, 40, 50];
    let middle = &data[1..4];

    assert_eq!(sum_span(middle), 90);
    assert!(std::ptr::eq(&middle[0], &data[1]));
}
