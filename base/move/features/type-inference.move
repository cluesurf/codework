module demo::type_inference {
    use std::vector;

    public fun sum_doubled(): u64 {
        let items = vector[1, 2, 3];
        let mut total = 0;
        let mut i = 0;
        let len = vector::length(&items);
        while (i < len) {
            total = total + items[i] * 2;
            i = i + 1;
        };
        total
    }

    #[test]
    fun test_type_inference() {
        assert!(sum_doubled() == 12, 0);
    }
}
