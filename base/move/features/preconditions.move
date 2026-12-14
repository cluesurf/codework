module demo::preconditions {
    public fun safe_div(a: u64, b: u64): u64 {
        a / b
    }

    spec safe_div {
        requires b != 0;
        ensures result == a / b;
    }

    public fun guarded_div(a: u64, b: u64): u64 {
        if (b != 0) {
            safe_div(a, b)
        } else {
            0
        }
    }

    #[test]
    fun test_preconditions() {
        assert!(guarded_div(10, 2) == 5, 0);
        assert!(guarded_div(10, 0) == 0, 1);
    }
}
