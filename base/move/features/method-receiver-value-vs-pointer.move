module demo::method_receiver_value_vs_pointer {
    public struct Counter has copy, drop {
        count: u64,
    }

    public fun increment_copy(mut self: Counter): u64 {
        self.count = self.count + 1;
        self.count
    }

    public fun increment_in_place(self: &mut Counter) {
        self.count = self.count + 1;
    }

    #[test]
    fun test_receivers() {
        let mut counter = Counter { count: 0 };
        let copied = counter.increment_copy();
        assert!(copied == 1 && counter.count == 0, 0);

        counter.increment_in_place();
        assert!(counter.count == 1, 1);
    }
}
