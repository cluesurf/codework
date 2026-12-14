module demo::higher_order_functions {
    public fun apply_twice(f: |u64| u64 has copy + drop, value: u64): u64 {
        f(f(value))
    }

    #[test]
    fun test_higher_order_functions() {
        assert!(apply_twice(|x| x + 3, 4) == 10, 0);
        assert!(apply_twice(|x| x * 2, 3) == 12, 1);
    }
}
