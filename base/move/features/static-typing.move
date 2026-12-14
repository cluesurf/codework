module demo::static_typing {
    public fun line_total(unit_price: u64, quantity: u64): u64 {
        unit_price * quantity
    }

    #[test]
    fun test_static_typing() {
        let total: u64 = line_total(15, 3);
        assert!(total == 45, 0);
    }
}
