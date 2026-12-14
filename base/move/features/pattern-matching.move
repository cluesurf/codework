module demo::pattern_matching {
    public fun classify_score(score: u64): vector<u8> {
        match (score) {
            100 => b"perfect",
            s if (s >= 80 && s <= 99) => b"strong",
            s if (s >= 60 && s <= 79) => b"passing",
            _ => b"retry",
        }
    }

    #[test]
    fun test_pattern_matching() {
        assert!(classify_score(100) == b"perfect", 0);
        assert!(classify_score(88) == b"strong", 1);
        assert!(classify_score(65) == b"passing", 2);
        assert!(classify_score(42) == b"retry", 3);
    }
}
