mod code;

use code::{new_ledger, balance_of, mint, transfer};

fn main(amount: u64) -> pub u64 {
    let owner: Field = 1;
    let alice: Field = 2;
    let bob: Field = 3;
    let ledger = new_ledger(owner, [owner, alice, bob]);
    let funded = mint(ledger, owner, alice, 1000);
    let moved = transfer(funded, alice, bob, amount);
    balance_of(moved, bob)
}

#[test]
fn test_mint_transfer_and_conservation() {
    let owner: Field = 1;
    let alice: Field = 2;
    let bob: Field = 3;
    let ledger = new_ledger(owner, [owner, alice, bob]);
    let funded = mint(ledger, owner, alice, 1000);
    assert(balance_of(funded, alice) == 1000);
    assert(funded.total_supply == 1000);

    let moved = transfer(funded, alice, bob, 350);
    assert(balance_of(moved, alice) == 650);
    assert(balance_of(moved, bob) == 350);
    assert(moved.total_supply == 1000);
}

#[test(should_fail_with = "insufficient_balance")]
fn test_rejects_underflow() {
    let owner: Field = 1;
    let alice: Field = 2;
    let bob: Field = 3;
    let ledger = new_ledger(owner, [owner, alice, bob]);
    let funded = mint(ledger, owner, alice, 100);
    let _ = transfer(funded, alice, bob, 101);
}

#[test(should_fail_with = "unauthorized")]
fn test_rejects_unauthorized_mint() {
    let owner: Field = 1;
    let alice: Field = 2;
    let bob: Field = 3;
    let ledger = new_ledger(owner, [owner, alice, bob]);
    let _ = mint(ledger, alice, alice, 50);
}
