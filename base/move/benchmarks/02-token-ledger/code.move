module codework::token_ledger {
    use std::vector;

    const E_UNAUTHORIZED: u64 = 1;
    const E_ZERO_AMOUNT: u64 = 2;
    const E_INSUFFICIENT_BALANCE: u64 = 3;

    struct AccountEntry has copy, drop, store {
        owner: address,
        balance: u64,
    }

    struct TokenLedger has drop, store {
        admin: address,
        total_supply: u64,
        entries: vector<AccountEntry>,
    }

    public fun new(admin: address): TokenLedger {
        TokenLedger {
            admin,
            total_supply: 0,
            entries: vector::empty<AccountEntry>(),
        }
    }

    fun find_index(entries: &vector<AccountEntry>, account: address): (bool, u64) {
        let len = vector::length(entries);
        let i = 0;
        while (i < len) {
            let entry = vector::borrow(entries, i);
            if (entry.owner == account) {
                return (true, i)
            };
            i = i + 1;
        };
        (false, 0)
    }

    public fun total_supply(ledger: &TokenLedger): u64 {
        ledger.total_supply
    }

    public fun balance_of(ledger: &TokenLedger, account: address): u64 {
        let (found, idx) = find_index(&ledger.entries, account);
        if (found) {
            vector::borrow(&ledger.entries, idx).balance
        } else {
            0
        }
    }

    public fun mint(ledger: &mut TokenLedger, caller: address, recipient: address, amount: u64) {
        assert!(caller == ledger.admin, E_UNAUTHORIZED);
        assert!(amount > 0, E_ZERO_AMOUNT);
        let (found, idx) = find_index(&ledger.entries, recipient);
        if (found) {
            let entry = vector::borrow_mut(&mut ledger.entries, idx);
            entry.balance = entry.balance + amount;
        } else {
            vector::push_back(&mut ledger.entries, AccountEntry { owner: recipient, balance: amount });
        };
        ledger.total_supply = ledger.total_supply + amount;
    }

    public fun transfer(ledger: &mut TokenLedger, sender: address, recipient: address, amount: u64) {
        assert!(amount > 0, E_ZERO_AMOUNT);
        let (sender_found, sender_idx) = find_index(&ledger.entries, sender);
        assert!(sender_found, E_INSUFFICIENT_BALANCE);
        let sender_entry = vector::borrow_mut(&mut ledger.entries, sender_idx);
        assert!(sender_entry.balance >= amount, E_INSUFFICIENT_BALANCE);
        sender_entry.balance = sender_entry.balance - amount;

        let (rec_found, rec_idx) = find_index(&ledger.entries, recipient);
        if (rec_found) {
            let rec_entry = vector::borrow_mut(&mut ledger.entries, rec_idx);
            rec_entry.balance = rec_entry.balance + amount;
        } else {
            vector::push_back(&mut ledger.entries, AccountEntry { owner: recipient, balance: amount });
        };
    }
}
