module demo::bitwise_operators {
    // Move uses hexadecimal masks (0x0C = 1100b, 0x0A = 1010b) and XOR for masked NOT.
    #[test]
    fun test_bitwise_operators() {
        let mask_a: u8 = 0x0C;
        let mask_b: u8 = 0x0A;

        let both = mask_a & mask_b;
        let either = mask_a | mask_b;
        let exclusive = mask_a ^ mask_b;
        let inverted_nibble = mask_a ^ 0x0F;

        assert!(both == 8, 0);
        assert!(either == 14, 1);
        assert!(exclusive == 6, 2);
        assert!(inverted_nibble == 3, 3);
    }
}
