// Multiply the input by two without mutating caller state.
fn double_value(number: i32) -> i32 {
    number * 2 // trailing comment explains the scale factor
}

#[kani::proof]
fn verify_double_value() {
    assert_eq!(double_value(6), 12);
    assert_eq!(double_value(-3), -6);

    let number: i16 = kani::any();
    assert_eq!(double_value(number as i32), (number as i32) + (number as i32));
}
