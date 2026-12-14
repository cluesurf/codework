use core::dict::{Felt252Dict, Felt252DictTrait};

#[derive(Destruct)]
pub struct TokenLedger {
    pub owner: felt252,
    pub total_supply: u128,
    pub balances: Felt252Dict<u128>,
}

pub fn new_ledger(owner: felt252) -> TokenLedger {
    TokenLedger {
        owner,
        total_supply: 0_u128,
        balances: Default::default(),
    }
}

pub fn balance_of(ref ledger: TokenLedger, account: felt252) -> u128 {
    ledger.balances.get(account)
}

pub fn mint(
    ref ledger: TokenLedger,
    caller: felt252,
    recipient: felt252,
    amount: u128,
) -> Result<(), felt252> {
    if caller != ledger.owner {
        return Result::Err('unauthorized');
    }
    if recipient == 0 {
        return Result::Err('zero_address');
    }
    if amount == 0_u128 {
        return Result::Err('zero_amount');
    }
    let current = ledger.balances.get(recipient);
    ledger.balances.insert(recipient, current + amount);
    ledger.total_supply += amount;
    Result::Ok(())
}

pub fn transfer(
    ref ledger: TokenLedger,
    sender: felt252,
    recipient: felt252,
    amount: u128,
) -> Result<(), felt252> {
    if recipient == 0 {
        return Result::Err('zero_address');
    }
    if amount == 0_u128 {
        return Result::Err('zero_amount');
    }
    let sender_balance = ledger.balances.get(sender);
    if sender_balance < amount {
        return Result::Err('insufficient_balance');
    }
    ledger.balances.insert(sender, sender_balance - amount);
    let recipient_balance = ledger.balances.get(recipient);
    ledger.balances.insert(recipient, recipient_balance + amount);
    Result::Ok(())
}
