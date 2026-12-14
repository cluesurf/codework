module demo::continue_demo {
    use std::vector;

    public fun sum_positive(items: &vector<i64>): i64 {
        let mut total: i64 = 0;
        let mut i = 0;
        let len = vector::length(items);
        while (i < len) {
            let value = items[i];
            i = i + 1;
            if (value < 0) {
                continue
            };
            total = total + value;
        };
        total
    }

    #[test]
    fun test_continue() {
        assert!(sum_positive(&vector[3, -1, 4, -2, 5]) == 12, 0);
        assert!(sum_positive(&vector[-5, -1]) == 0, 1);
    }
}
