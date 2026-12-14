use vstd::prelude::*;

verus! {

pub fn line_total(unit_price: i64, quantity: i64) -> (total: i64)
    requires
        0 <= unit_price <= 1_000_000,
        0 <= quantity <= 1_000_000,
    ensures
        total == unit_price * quantity,
{
    unit_price * quantity
}

} // verus!

fn main() {
    assert_eq!(line_total(15, 3), 45);
}
