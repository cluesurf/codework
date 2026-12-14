module demo::bottom_type {
    const E_NOT_POSITIVE: u64 = 1;

    // `abort` diverges with the bottom type, unifying with any branch return type.
    public macro fun fail($code: u64) {
        abort $code
    }

    public fun require_positive(n: i64): i64 {
        if (n > 0) {
            n
        } else {
            fail!(E_NOT_POSITIVE)
        }
    }

    #[test]
    fun test_require_positive() {
        assert!(require_positive(8) == 8, 0);
    }

    #[test]
    #[expected_failure(abort_code = E_NOT_POSITIVE)]
    fun test_require_positive_diverges() {
        require_positive(-1);
    }
}
