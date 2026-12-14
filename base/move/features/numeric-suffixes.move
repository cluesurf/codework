module demo::numeric_suffixes {
    use std::bcs;
    use std::vector;

    // Move omits floating-point types for determinism; ratios use scaled integers (500 = 0.500).
    #[test]
    fun test_numeric_suffixes() {
        let small = 255u8;
        let wide = 1000i64;
        let ratio_millis = 500u32;

        assert!(vector::length(&bcs::to_bytes(&small)) == 1, 0);
        assert!(vector::length(&bcs::to_bytes(&wide)) == 8, 1);
        assert!(vector::length(&bcs::to_bytes(&ratio_millis)) == 4, 2);
        assert!(small == 255 && wide == 1000 && ratio_millis == 500, 3);
    }
}
