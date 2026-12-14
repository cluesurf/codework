fn line_total(unit_price: u32, quantity: u32) -> u32 {
    unit_price * quantity
}

fn main() {
    let total = line_total(15, 3);
    assert_eq!(total, 45);
    // Passing mismatched types like `line_total("15", 3)` fails at compile time.
}
