module demo::postconditions {
    public fun abs_val(x: i64): i64 {
        if (x < 0) {
            -x
        } else {
            x
        }
    }

    spec abs_val {
        ensures result >= 0 && (result == x || result == -x);
    }

    #[test]
    fun test_postconditions() {
        assert!(abs_val(-7) == 7, 0);
        assert!(abs_val(4) == 4, 1);
    }
}
