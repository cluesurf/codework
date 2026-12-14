module demo::conditional_expressions {
    public fun classify(temp: i64): vector<u8> {
        let tier = if (temp >= 30) {
            b"hot"
        } else if (temp >= 15) {
            b"mild"
        } else {
            b"cold"
        };
        tier
    }

    #[test]
    fun test_conditional_expressions() {
        assert!(classify(32) == b"hot", 0);
        assert!(classify(20) == b"mild", 1);
        assert!(classify(5) == b"cold", 2);
    }
}
