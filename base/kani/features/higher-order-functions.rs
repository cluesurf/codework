fn apply_twice<F: Fn(i32) -> i32>(transform: F, value: i32) -> i32 {
    transform(transform(value))
}

#[kani::proof]
fn verify_higher_order_functions() {
    assert_eq!(apply_twice(|x| x + 3, 4), 10);
    assert_eq!(apply_twice(|x| x * 2, 3), 12);

    let input: i32 = kani::any();
    kani::assume((-1_000..=1_000).contains(&input));
    assert_eq!(apply_twice(|x| x + 3, input), input + 6);
}
