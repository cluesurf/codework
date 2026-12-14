module demo::array_bounds_checking {
    public fun read_at(nums: &vector<u64>, index: u64): u64 {
        nums[index]
    }

    #[test]
    fun test_in_bounds() {
        let nums = vector[10u64, 20u64, 30u64];
        assert!(read_at(&nums, 2) == 30, 0);
    }

    #[test]
    #[expected_failure]
    fun test_out_of_bounds_aborts() {
        let nums = vector[10u64, 20u64, 30u64];
        read_at(&nums, 5);
    }
}
