fn append_value(list: &mut Vec<i32>, value: i32) {
    list.push(value);
}

#[kani::proof]
fn verify_exclusive_borrowing() {
    let mut numbers = vec![1, 2];
    append_value(&mut numbers, 9);
    // Two simultaneous `&mut numbers` borrows are rejected statically (E0499).
    assert_eq!(numbers, vec![1, 2, 9]);
}
