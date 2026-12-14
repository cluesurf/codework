fn main() {
    let make_adder = |step: i32| |value: i32| value + step;
    let add_five = make_adder(5);
    let add_ten = make_adder(10);

    assert_eq!(add_five(7), 12);
    assert_eq!(add_ten(3), 13);
}
