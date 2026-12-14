module demo::class_invariants {
    const E_INSUFFICIENT_FUNDS: u64 = 1;

    struct Account has drop {
        balance: i64,
    }

    spec Account {
        invariant balance >= 0;
    }

    public fun new(initial: i64): Account {
        assert!(initial >= 0, E_INSUFFICIENT_FUNDS);
        Account { balance: initial }
    }

    public fun deposit(account: &mut Account, amount: i64) {
        assert!(amount >= 0, E_INSUFFICIENT_FUNDS);
        account.balance = account.balance + amount;
    }

    public fun withdraw(account: &mut Account, amount: i64) {
        assert!(amount >= 0 && account.balance >= amount, E_INSUFFICIENT_FUNDS);
        account.balance = account.balance - amount;
    }

    spec withdraw {
        requires amount >= 0 && amount <= account.balance;
        ensures account.balance == old(account.balance) - amount;
    }

    #[test]
    fun test_account_invariant() {
        let mut account = new(10);
        deposit(&mut account, 5);
        withdraw(&mut account, 9);
        assert!(account.balance == 6, 0);
    }

    #[test]
    #[expected_failure(abort_code = E_INSUFFICIENT_FUNDS)]
    fun test_overdraft_aborts() {
        let mut account = new(10);
        withdraw(&mut account, 15);
    }
}
