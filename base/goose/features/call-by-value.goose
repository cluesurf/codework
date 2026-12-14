fn addTenLocally(amount: i32) -> i32 {
    var local = amount;
    local = local + 10;
    return local;
}

fn main() {
    let price = 50;
    let adjusted = addTenLocally(price);
    print(adjusted, " ", price); // 60 50
}
