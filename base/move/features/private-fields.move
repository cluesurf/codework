module demo::secret_counter {
    // All struct fields in Move are strictly private to their declaring module.
    public struct SecretCounter has drop {
        count: u64,
    }

    public fun new(): SecretCounter {
        SecretCounter { count: 0 }
    }

    public fun next(self: &mut SecretCounter): u64 {
        self.count = self.count + 1;
        self.count
    }
}

module demo::secret_counter_caller {
    use demo::secret_counter;

    #[test]
    fun test_private_fields() {
        let mut counter = secret_counter::new();
        // Direct access `counter.count` fails compilation outside `demo::secret_counter`.
        assert!(counter.next() == 1, 0);
        assert!(counter.next() == 2, 1);
    }
}
