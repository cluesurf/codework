module demo::memory_safety {
    use std::vector;

    public fun sum_slice(nums: &vector<u64>): u64 {
        let mut total: u64 = 0;
        let mut i = 0;
        let len = vector::length(nums);
        while (i < len) {
            total = total + nums[i];
            i = i + 1;
        };
        total
    }

    #[test]
    fun test_memory_safety_without_gc() {
        let mut nums = vector[2u64, 4u64, 6u64];
        let total = sum_slice(&nums);
        assert!(total == 12, 0);

        // Immutable borrow ended; exclusive mutation is now statically safe without GC.
        vector::push_back(&mut nums, 8);
        assert!(vector::length(&nums) == 4, 1);
    }
}
