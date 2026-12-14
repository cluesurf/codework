module demo::value_carrying_break {
    use std::vector;

    public fun first_doubled_over_ten(nums: &vector<u64>): u64 {
        let mut i = 0;
        let len = vector::length(nums);
        let result = loop {
            if (i >= len) {
                break 0
            };
            let n = nums[i];
            if (n > 10) {
                break n * 2
            };
            i = i + 1;
        };
        result
    }

    #[test]
    fun test_value_carrying_break() {
        assert!(first_doubled_over_ten(&vector[3, 7, 12, 19]) == 24, 0);
        assert!(first_doubled_over_ten(&vector[1, 2, 11]) == 22, 1);
    }
}
