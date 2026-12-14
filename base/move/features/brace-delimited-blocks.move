module demo::brace_delimited_blocks {
    public fun clamp(value: i64, low: i64, high: i64): i64 {
        if (value < low) {
            low
        } else if (value > high) {
            high
        } else {
            value
        }
    }

    #[test]
    fun test_clamp() {
        assert!(clamp(15, 0, 10) == 10, 0);
        assert!(clamp(-3, 0, 10) == 0, 1);
        assert!(clamp(7, 0, 10) == 7, 2);
    }
}
