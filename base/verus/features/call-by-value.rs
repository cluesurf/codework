use vstd::prelude::*;

verus! {

pub fn add_ten_locally(mut amount: i32) -> (result: i32)
    requires
        amount <= i32::MAX - 10,
    ensures
        result == amount + 10,
{
    amount = amount + 10;
    amount
}

} // verus!

fn main() {
    let price = 50;
    let updated = add_ten_locally(price);
    assert_eq!(updated, 60);
    assert_eq!(price, 50);
}
