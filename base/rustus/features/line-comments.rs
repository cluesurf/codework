// Doubles an integer input inside a Rustus validator helper.
#[rustus::compile]
pub fn double_value(n: i64) -> i64 {
    n * 2 // Multiply input by 2 to return the doubled result.
}

fn main() {
    assert_eq!(double_value(6), 12);
}
