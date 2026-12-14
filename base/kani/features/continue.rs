fn sum_positive(items: &[i32]) -> i32 {
    let mut total = 0;
    for &item in items {
        if item < 0 {
            continue;
        }
        total += item;
    }
    total
}

#[kani::proof]
#[kani::unwind(7)]
fn verify_continue() {
    assert_eq!(sum_positive(&[3, -1, 4, -2, 5]), 12);
    assert_eq!(sum_positive(&[-5, -1]), 0);
}
