module demo::generic_types {
    use std::vector;

    public fun first_or_default<T: copy + drop>(items: &vector<T>, fallback: T): T {
        if (vector::is_empty(items)) {
            fallback
        } else {
            items[0]
        }
    }

    #[test]
    fun test_generic_types() {
        let nums = vector[10u64, 20u64];
        let empty = vector::empty<vector<u8>>();
        assert!(first_or_default(&nums, 0) == 10, 0);
        assert!(first_or_default(&empty, b"none") == b"none", 1);
    }
}
