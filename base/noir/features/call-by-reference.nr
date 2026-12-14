fn swap_values(left: &mut i32, right: &mut i32) {
    let saved = *left;
    *left = *right;
    *right = saved;
}

#[test]
fn test_call_by_reference() {
    let mut alpha: i32 = 10;
    let mut beta: i32 = 25;
    swap_values(&mut alpha, &mut beta);
    assert_eq(alpha, 25);
    assert_eq(beta, 10);

    let mut first: i32 = -1;
    let mut second: i32 = 4;
    swap_values(&mut first, &mut second);
    assert_eq(first, 4);
    assert_eq(second, -1);
}
