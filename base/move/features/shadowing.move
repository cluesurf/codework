module demo::shadowing {
    use std::vector;

    fun parse_ascii_u64(bytes: vector<u8>): u64 {
        let mut acc: u64 = 0;
        let mut i = 0;
        let len = vector::length(&bytes);
        while (i < len) {
            acc = acc * 10 + ((bytes[i] - 48) as u64);
            i = i + 1;
        };
        acc
    }

    public fun shadow_demo(): u64 {
        let value = b"42";
        let value = parse_ascii_u64(value);
        let value = value * 2;
        value
    }

    #[test]
    fun test_shadowing() {
        assert!(shadow_demo() == 84, 0);
    }
}
