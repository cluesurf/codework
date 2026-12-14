fn add_ten_locally(mut amount: i64) -> i64 {
    amount = amount + 10;
    amount
}

fn main() {
    let price = 50;
    let updated = add_ten_locally(price);
    assert_eq!(updated, 60);
    assert_eq!(price, 50);
}
