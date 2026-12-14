fn sum_slice(items: &[i32]) -> i32 {
    let mut total = 0;
    for &item in items {
        total += item;
    }
    total
}

#[kani::proof]
#[kani::unwind(5)]
fn verify_slices() {
    let items = [10, 20, 30, 40, 50];
    let middle = &items[1..4];
    assert_eq!(sum_slice(middle), 90);
    assert!(std::ptr::eq(&middle[0], &items[1]));
}
