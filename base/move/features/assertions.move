module demo::assertions {
    const E_NON_POSITIVE_DENOMINATOR: u64 = 1;

    public fun positive_ratio(numerator: u64, denominator: u64): u64 {
        assert!(denominator > 0, E_NON_POSITIVE_DENOMINATOR);
        numerator / denominator
    }

    #[test]
    fun test_positive_ratio() {
        assert!(positive_ratio(10, 2) == 5, 0);
    }

    #[test]
    #[expected_failure(abort_code = E_NON_POSITIVE_DENOMINATOR)]
    fun test_zero_denominator_aborts() {
        positive_ratio(10, 0);
    }
}
