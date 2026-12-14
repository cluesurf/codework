module demo::exclusive_borrowing {
    use std::vector;

    public fun append_value(list: &mut vector<u64>, value: u64) {
        vector::push_back(list, value);
    }

    #[test]
    fun test_exclusive_borrowing() {
        let mut nums = vector[1u64, 2u64];
        // Move's borrow checker enforces exclusive access while `&mut nums` is active.
        append_value(&mut nums, 9);
        assert!(nums == vector[1u64, 2u64, 9u64], 0);
    }
}
