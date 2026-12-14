fn add_ten_locally(mut amount: i32) -> i32 {
    amount = amount + 10;
    amount
}

#[test]
fn test_call_by_value() {
    let price: i32 = 50;
    let updated = add_ten_locally(price);
    assert_eq(updated, 60);
    assert_eq(price, 50);

    let zero_price: i32 = 0;
    assert_eq(add_ten_locally(zero_price), 10);
    assert_eq(zero_price, 0);
}
