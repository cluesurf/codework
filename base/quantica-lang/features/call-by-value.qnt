fn add_ten_locally(mut amount: int) -> int {
    amount = amount + 10;
    return amount;
}

fn main() {
    let price: int = 50;
    let updated: int = add_ten_locally(price);
    print(updated);
    print(price);

    let zero_price: int = 0;
    let from_zero: int = add_ten_locally(zero_price);
    print(from_zero);
    print(zero_price);
}
