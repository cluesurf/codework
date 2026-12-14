module demo::built_in_test_blocks {
    public fun add(a: u64, b: u64): u64 {
        a + b
    }

    // Discovered and executed directly by `sui move test` or `move test`.
    #[test]
    fun adds_integers() {
        assert!(add(2, 3) == 5, 0);
    }
}
