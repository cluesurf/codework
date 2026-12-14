module demo::radix_literals {
    // Move natively supports decimal, 0x hexadecimal integers, and x"2A" hex byte strings.
    #[test]
    fun test_radix_literals() {
        let decimal_val = 42u8;
        let hex_upper = 0x2Au8;
        let hex_separated = 0x00_2Au8;
        let hex_bytes = x"2A";
        let hex_byte = hex_bytes[0];

        assert!(decimal_val == hex_upper, 0);
        assert!(hex_upper == hex_separated, 1);
        assert!(hex_separated == hex_byte, 2);
    }
}
