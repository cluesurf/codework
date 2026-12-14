fn add_ten_locally(mut amount: i32) -> i32 {
    amount = amount + 10;
    amount
}

#[kani::proof]
fn verify_call_by_value() {
    let price = 50;
    let adjusted = add_ten_locally(price);
    assert_eq!(adjusted, 60);
    assert_eq!(price, 50);

    let symbolic: i32 = kani::any();
    kani::assume(symbolic <= i32::MAX - 10);
    assert_eq!(add_ten_locally(symbolic), symbolic + 10);
}
