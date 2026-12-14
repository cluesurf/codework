module demo::early_return {
    use std::vector;

    public fun first_even(nums: &vector<i64>): i64 {
        let mut i = 0;
        let len = vector::length(nums);
        while (i < len) {
            let n = nums[i];
            if (n % 2 == 0) {
                return n
            };
            i = i + 1;
        };
        -1
    }

    #[test]
    fun test_early_return() {
        assert!(first_even(&vector[1, 3, 8, 10]) == 8, 0);
        assert!(first_even(&vector[1, 3, 5]) == -1, 1);
    }
}
