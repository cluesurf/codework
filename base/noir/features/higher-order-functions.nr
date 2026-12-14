fn apply_twice<Env>(operation: fn[Env](i32) -> i32, value: i32) -> i32 {
    operation(operation(value))
}

#[test]
fn test_higher_order_functions() {
    assert_eq(apply_twice(|x| x + 3, 4), 10);
    assert_eq(apply_twice(|x| x * 2, 3), 12);
}
