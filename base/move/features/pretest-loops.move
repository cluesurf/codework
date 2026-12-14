module demo::pretest_loops {
    public fun halvings(mut n: u64): u64 {
        let mut count: u64 = 0;
        while (n > 1) {
            n = n / 2;
            count = count + 1;
        };
        count
    }

    #[test]
    fun test_pretest_loops() {
        assert!(halvings(16) == 4, 0);
        assert!(halvings(1) == 0, 1);
    }
}
