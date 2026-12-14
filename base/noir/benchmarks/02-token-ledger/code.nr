pub struct TokenLedger<let N: u32> {
    pub owner: Field,
    pub total_supply: u64,
    pub accounts: [Field; N],
    pub balances: [u64; N],
}

pub fn new_ledger<let N: u32>(owner: Field, accounts: [Field; N]) -> TokenLedger<N> {
    TokenLedger {
        owner,
        total_supply: 0,
        accounts,
        balances: [0; N],
    }
}

pub fn balance_of<let N: u32>(ledger: TokenLedger<N>, account: Field) -> u64 {
    let mut result: u64 = 0;
    for i in 0..N {
        if ledger.accounts[i] == account {
            result = ledger.balances[i];
        }
    }
    result
}

pub fn mint<let N: u32>(
    mut ledger: TokenLedger<N>,
    caller: Field,
    recipient: Field,
    amount: u64,
) -> TokenLedger<N> {
    assert(caller == ledger.owner, "unauthorized");
    assert(amount > 0, "zero_amount");
    let mut found = false;
    for i in 0..N {
        if ledger.accounts[i] == recipient {
            ledger.balances[i] += amount;
            found = true;
        }
    }
    assert(found, "unknown_account");
    ledger.total_supply += amount;
    ledger
}

pub fn transfer<let N: u32>(
    mut ledger: TokenLedger<N>,
    sender: Field,
    recipient: Field,
    amount: u64,
) -> TokenLedger<N> {
    assert(amount > 0, "zero_amount");
    let mut sender_found = false;
    let mut recipient_found = false;

    for i in 0..N {
        if ledger.accounts[i] == sender {
            assert(ledger.balances[i] >= amount, "insufficient_balance");
            ledger.balances[i] -= amount;
            sender_found = true;
        }
    }
    for i in 0..N {
        if ledger.accounts[i] == recipient {
            ledger.balances[i] += amount;
            recipient_found = true;
        }
    }
    assert(sender_found, "unknown_sender");
    assert(recipient_found, "unknown_recipient");
    ledger
}
