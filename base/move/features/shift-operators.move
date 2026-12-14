module demo::shift_operators {
    #[test]
    fun test_shift_operators() {
        let left_shifted: u32 = 3u32 << 2;
        let arith_right: i32 = -16i32 >> 2;
        // 0xFFFFFFF0 is the 32-bit two's-complement bit pattern of -16.
        let logical_right: u32 = 0xFFFFFFF0u32 >> 2;

        assert!(left_shifted == 12, 0);
        assert!(arith_right == -4, 1);
        assert!(logical_right == 1073741820, 2);
    }
}
