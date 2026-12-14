module demo::stats {
    public fun min(a: i64, b: i64): i64 {
        if (a < b) { a } else { b }
    }

    public fun max(a: i64, b: i64): i64 {
        if (a > b) { a } else { b }
    }

    public fun abs(a: i64): i64 {
        if (a < 0) { -a } else { a }
    }
}

module demo::selective_caller {
    use demo::stats::{min, max};

    #[test]
    fun test_selective_imports() {
        assert!(min(3, 7) == 3, 0);
        assert!(max(3, 7) == 7, 1);
        // Calling `abs(-3)` fails at compile time because `abs` was not imported.
    }
}
