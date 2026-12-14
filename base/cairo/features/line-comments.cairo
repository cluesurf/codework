// Doubles an integer value while ignoring all line-comment text.
fn double_value(value: i32) -> i32 {
    value * 2 // Multiply input by 2 to produce the doubled result.
}

fn main() {
    assert_eq!(double_value(6), 12);
    assert_eq!(double_value(-3), -6);
}
