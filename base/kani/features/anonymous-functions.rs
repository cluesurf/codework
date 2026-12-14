fn make_adder(step: i32) -> impl Fn(i32) -> i32 {
    move |value| value + step
}

#[kani::proof]
fn verify_anonymous_functions() {
    let add_five = make_adder(5);
    assert_eq!(add_five(7), 12);
    assert_eq!(make_adder(10)(3), 13);

    let step: i32 = kani::any();
    let value: i32 = kani::any();
    kani::assume((-1_000..=1_000).contains(&step) && (-1_000..=1_000).contains(&value));
    assert_eq!(make_adder(step)(value), value + step);
}
