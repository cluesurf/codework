fn line_total(unit_price: int, quantity: int) -> int {
    return unit_price * quantity;
}

fn main() {
    let total: int = line_total(15, 3);
    // line_total("15", 3); // compile error: expected int, found str
}
