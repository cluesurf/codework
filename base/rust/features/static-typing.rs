fn line_total(unit_price: i32, quantity: i32) -> i32 {
    unit_price * quantity
}

fn main() {
    let total: i32 = line_total(15, 3);
    println!("{total}");
}
