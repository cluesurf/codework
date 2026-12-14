module demo::zero_ambient_io_purity {
    use std::vector;

    // Move provides zero ambient clock, filesystem, or environment primitives.
    public fun normalize_name(input: vector<u8>): vector<u8> {
        let len = vector::length(&input);
        let mut start = 0;
        while (start < len && input[start] == 32) {
            start = start + 1;
        };
        let mut end = len;
        while (end > start && input[end - 1] == 32) {
            end = end - 1;
        };
        let mut out = vector::empty<u8>();
        let mut i = start;
        while (i < end) {
            let b = input[i];
            let lower = if (b >= 65 && b <= 90) { b + 32 } else { b };
            vector::push_back(&mut out, lower);
            i = i + 1;
        };
        out
    }

    #[test]
    fun test_pure_normalize() {
        assert!(normalize_name(b" Ada ") == b"ada", 0);
    }
}
