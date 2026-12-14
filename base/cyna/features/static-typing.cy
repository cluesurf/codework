fn line_total(unit_price: i64, quantity: i64): i64 {
    return unit_price * quantity;
}

fn main(): i32 {
    const total: i64 = line_total(15, 3);
    // line_total("15", 3); // compile error: expected i64
    return if total == 45 { 0 } else { 1 };
}
