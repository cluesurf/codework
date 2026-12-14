module demo::nominal_compatibility {
    public struct Account has copy, drop {
        id: u64,
    }

    public struct Customer has copy, drop {
        id: u64,
    }

    public fun close_account(account: Account): u64 {
        account.id
    }

    #[test]
    fun test_nominal_compatibility() {
        let account = Account { id: 1 };
        let _customer = Customer { id: 1 };
        // `close_account(_customer)` fails at compile time despite matching fields.
        assert!(close_account(account) == 1, 0);
    }
}
