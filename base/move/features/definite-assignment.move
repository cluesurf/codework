module demo::definite_assignment {
    public fun classify_score(score: u64): vector<u8> {
        let status: vector<u8>;
        if (score >= 50) {
            status = b"high";
        } else {
            status = b"low";
        };
        // Omitting the `else` branch fails Move's definite-assignment check.
        status
    }

    #[test]
    fun test_definite_assignment() {
        assert!(classify_score(72) == b"high", 0);
        assert!(classify_score(30) == b"low", 1);
    }
}
