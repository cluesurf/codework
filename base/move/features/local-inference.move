module demo::local_inference {
    use std::vector;

    // Move omits floating-point types; scores [1.5, 2.5] are stored as scaled tenths [15, 25].
    public fun summarize(): u64 {
        let count = 42;
        let scores_tenths = vector[15, 25];
        count + vector::length(&scores_tenths)
    }

    #[test]
    fun test_local_inference() {
        assert!(summarize() == 44, 0);
    }
}
