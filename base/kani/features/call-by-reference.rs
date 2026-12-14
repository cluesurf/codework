fn swap_values(left: &mut i32, right: &mut i32) {
    let saved = *left;
    *left = *right;
    *right = saved;
}

#[kani::proof]
fn verify_call_by_reference() {
    let mut alpha = 10;
    let mut beta = 25;
    swap_values(&mut alpha, &mut beta);
    assert_eq!((alpha, beta), (25, 10));

    let original_left: i32 = kani::any();
    let original_right: i32 = kani::any();
    let mut left = original_left;
    let mut right = original_right;
    swap_values(&mut left, &mut right);
    assert_eq!((left, right), (original_right, original_left));
}
