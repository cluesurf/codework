fn add_ten_locally(mut amount: i32) -> i32 {
    amount = amount + 10;
    amount
}

fn main() {
    let price: i32 = 50;
    let adjusted = add_ten_locally(price);

    assert_eq!(adjusted, 60);
    assert_eq!(price, 50);
    assert_eq!(add_ten_locally(0), 10);
}
