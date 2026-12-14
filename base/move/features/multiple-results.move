module demo::multiple_results {
    public fun divmod(dividend: u64, divisor: u64): (u64, u64) {
        (dividend / divisor, dividend % divisor)
    }

    #[test]
    fun test_multiple_results() {
        let (quotient, remainder) = divmod(17, 5);
        assert!(quotient == 3 && remainder == 2, 0);
    }
}
