module demo::call_by_value {
    public fun add_ten_locally(mut amount: u64): u64 {
        amount = amount + 10;
        amount
    }

    #[test]
    fun test_call_by_value() {
        let price: u64 = 50;
        let updated = add_ten_locally(price);
        assert!(updated == 60, 0);
        assert!(price == 50, 1);
        assert!(add_ten_locally(0) == 10, 2);
    }
}
