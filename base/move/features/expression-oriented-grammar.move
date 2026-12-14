module demo::expression_oriented_grammar {
    use std::string::{Self, String};

    public fun parity(n: u64): String {
        let label = if (n % 2 == 0) {
            string::utf8(b"even")
        } else {
            string::utf8(b"odd")
        };
        label
    }

    #[test]
    fun test_parity() {
        assert!(parity(4) == string::utf8(b"even"), 0);
        assert!(parity(7) == string::utf8(b"odd"), 1);
    }
}
