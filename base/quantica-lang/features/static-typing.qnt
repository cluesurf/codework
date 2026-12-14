fn line_total(unit_price: int, quantity: int) -> int {
    return unit_price * quantity;
}

fn main() {
    let total: int = line_total(15, 3);
    // Static type checking rejects mismatched types before execution:
    // let invalid: int = line_total("15", 3);
    print(total);
}
