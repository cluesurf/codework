#[rustus::compile]
pub fn line_total(unit_price: i64, quantity: i64) -> i64 {
    unit_price * quantity
}

fn main() {
    let total: i64 = line_total(15, 3);
    assert_eq!(total, 45);
    // line_total("15", 3); // compile-time type mismatch
}
