use prusti_contracts::*;

#[pure]
#[requires(0 <= unit_price && unit_price <= 10_000)]
#[requires(0 <= quantity && quantity <= 10_000)]
#[ensures(result == unit_price * quantity)]
fn line_total(unit_price: i32, quantity: i32) -> i32 {
    unit_price * quantity
}

fn main() {
    assert_eq!(line_total(15, 3), 45);
}
