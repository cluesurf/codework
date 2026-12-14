module demo::or_patterns {
    const SAT: vector<u8> = b"Sat";
    const SUN: vector<u8> = b"Sun";

    public fun is_weekend(day: vector<u8>): bool {
        match (day) {
            SAT | SUN => true,
            _ => false,
        }
    }

    #[test]
    fun test_or_patterns() {
        assert!(is_weekend(b"Sat"), 0);
        assert!(is_weekend(b"Sun"), 1);
        assert!(!is_weekend(b"Mon"), 2);
    }
}
