fn lineTotal(unitPrice: i32, quantity: i32) -> i32 {
    return unitPrice * quantity;
}

fn main() {
    let total: i32 = lineTotal(15, 3);
    // lineTotal("15", 3); // compile-time type error: expected i32
    print(total); // 45
}
