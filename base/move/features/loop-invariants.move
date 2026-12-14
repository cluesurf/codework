module demo::loop_invariants {
    public fun sum_up_to(n: u64): u64 {
        let mut i: u64 = 0;
        let mut total: u64 = 0;
        while ({
            spec {
                invariant i <= n;
                invariant total == i * (i - 1) / 2;
            };
            i < n
        }) {
            total = total + i;
            i = i + 1;
        };
        total
    }

    spec sum_up_to {
        ensures result == n * (n - 1) / 2;
    }

    #[test]
    fun test_sum_up_to() {
        assert!(sum_up_to(5) == 10, 0);
        assert!(sum_up_to(0) == 0, 1);
    }
}
