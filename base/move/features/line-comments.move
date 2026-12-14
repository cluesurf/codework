module demo::line_comments {
    // Doubles a signed 64-bit integer and returns the product.
    public fun double_value(n: i64): i64 {
        2 * n // Multiply the input by 2 directly.
    }

    #[test]
    fun test_double_value() {
        assert!(double_value(6) == 12, 0);
        assert!(double_value(-3) == -6, 1);
    }
}
