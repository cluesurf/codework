fn add_ten_locally(amount: i32): i32 {
    var local: i32 = amount;
    local = local + 10;
    return local;
}

fn main(): i32 {
    const price: i32 = 50;
    const result: i32 = add_ten_locally(price);
    return if result == 60 && price == 50 { 0 } else { 1 };
}
