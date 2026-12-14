use prusti_contracts::*;

#[requires(amount <= i32::MAX - 10)]
#[ensures(result == old(amount) + 10)]
fn add_ten_locally(mut amount: i32) -> i32 {
    amount = amount + 10;
    amount
}

fn main() {
    let price = 50;
    let updated = add_ten_locally(price);
    assert_eq!(updated, 60);
    assert_eq!(price, 50);
}
