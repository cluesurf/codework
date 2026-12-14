#[test_only]
module codework::token_ledger_tests {
    use codework::token_ledger;

    #[test]
    fun test_mint_transfer_and_conservation() {
        let ledger = token_ledger::new(@0x1);
        token_ledger::mint(&mut ledger, @0x1, @0x2, 1000);
        assert!(token_ledger::balance_of(&ledger, @0x2) == 1000, 0);
        assert!(token_ledger::total_supply(&ledger) == 1000, 1);

        token_ledger::transfer(&mut ledger, @0x2, @0x3, 350);
        assert!(token_ledger::balance_of(&ledger, @0x2) == 650, 2);
        assert!(token_ledger::balance_of(&ledger, @0x3) == 350, 3);
        assert!(token_ledger::total_supply(&ledger) == 1000, 4);
    }

    #[test]
    #[expected_failure(abort_code = 3, location = codework::token_ledger)]
    fun test_rejects_underflow() {
        let ledger = token_ledger::new(@0x1);
        token_ledger::mint(&mut ledger, @0x1, @0x2, 100);
        token_ledger::transfer(&mut ledger, @0x2, @0x3, 101);
    }

    #[test]
    #[expected_failure(abort_code = 1, location = codework::token_ledger)]
    fun test_rejects_unauthorized_mint() {
        let ledger = token_ledger::new(@0x1);
        token_ledger::mint(&mut ledger, @0x2, @0x2, 50);
    }
}
