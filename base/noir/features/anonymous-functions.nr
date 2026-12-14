fn make_adder(step: i32) -> fn[(i32,)](i32) -> i32 {
    |x: i32| x + step
}

#[test]
fn test_anonymous_functions() {
    let add_five = make_adder(5);
    assert_eq(add_five(7), 12);
    assert_eq(make_adder(10)(3), 13);
}
