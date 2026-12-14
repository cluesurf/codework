module demo::documentation_comments {
    /// Doubles an unsigned 64-bit integer.
    ///
    /// # Parameters
    /// - `n`: The input integer to multiply by two.
    ///
    /// # Returns
    /// Twice the value of `n`, aborting on `u64` overflow.
    public fun double(n: u64): u64 {
        n * 2
    }

    #[test]
    fun test_double() {
        assert!(double(6) == 12, 0);
    }
}
