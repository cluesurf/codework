fn make_adder(step: i32) -> impl Fn(i32) -> i32 {
    move |value| value + step
}

fn main() {
    let add_five = make_adder(5);
    assert_eq!(add_five(7), 12);
    assert_eq!(make_adder(10)(3), 13);
}
