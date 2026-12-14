mod code;

use code::{new_ledger, balance_of, mint, transfer};

#[test]
fn test_mint_transfer_and_conservation() {
    let owner: felt252 = 'owner';
    let alice: felt252 = 'alice';
    let bob: felt252 = 'bob';
    let mut ledger = new_ledger(owner);

    assert(mint(ref ledger, owner, alice, 1000_u128).is_ok(), 'mint failed');
    assert(balance_of(ref ledger, alice) == 1000_u128, 'alice balance');
    assert(ledger.total_supply == 1000_u128, 'supply after mint');

    assert(transfer(ref ledger, alice, bob, 350_u128).is_ok(), 'transfer failed');
    assert(balance_of(ref ledger, alice) == 650_u128, 'alice after transfer');
    assert(balance_of(ref ledger, bob) == 350_u128, 'bob after transfer');
    assert(ledger.total_supply == 1000_u128, 'supply conservation');
}

#[test]
fn test_rejects_underflow_and_unauthorized_mint() {
    let owner: felt252 = 'owner';
    let alice: felt252 = 'alice';
    let bob: felt252 = 'bob';
    let mut ledger = new_ledger(owner);

    assert(mint(ref ledger, owner, alice, 100_u128).is_ok(), 'mint failed');

    let bad_transfer = transfer(ref ledger, alice, bob, 101_u128);
    assert(bad_transfer == Result::Err('insufficient_balance'), 'must reject underflow');
    assert(balance_of(ref ledger, alice) == 100_u128, 'alice unchanged');
    assert(balance_of(ref ledger, bob) == 0_u128, 'bob unchanged');

    let bad_mint = mint(ref ledger, alice, alice, 50_u128);
    assert(bad_mint == Result::Err('unauthorized'), 'must reject unauthorized mint');
}
