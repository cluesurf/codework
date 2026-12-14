module demo::vault {
    friend demo::auditor;

    public struct Vault has drop {
        secret_code: u64,
    }

    public fun new(secret_code: u64): Vault {
        Vault { secret_code }
    }

    // Only declared friend modules may invoke `public(friend)` functions.
    public(friend) fun read_secret(vault: &Vault): u64 {
        vault.secret_code
    }
}

module demo::auditor {
    use demo::vault::{Self, Vault};

    public fun audit_vault(vault: &Vault): u64 {
        vault::read_secret(vault)
    }

    #[test]
    fun test_friend_access() {
        let vault = vault::new(7419);
        assert!(audit_vault(&vault) == 7419, 0);
    }
}
