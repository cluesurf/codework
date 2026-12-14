module demo::digit_separators {
    #[test]
    fun test_digit_separators() {
        let one_million: u64 = 1_000_000;
        let hex_million: u64 = 0x0F_42_40;
        assert!(one_million == 1000000, 0);
        assert!(hex_million == one_million, 1);
    }
}
