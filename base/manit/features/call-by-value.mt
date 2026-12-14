fn add_ten_locally(mut amount: int) -> int {
    amount = amount + 10;
    return amount;
}

fn check_price() -> (int, int) {
    let price = 50;
    let adjusted = add_ten_locally(price);
    return (adjusted, price);
}
