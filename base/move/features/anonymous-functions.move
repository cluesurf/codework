module demo::anonymous_functions {
    // Move 2.2 supports first-class function values and closures capturing by value.
    public fun make_adder(step: u64): |u64| u64 has copy + drop {
        |x: u64| x + step
    }

    #[test]
    fun test_anonymous_closure() {
        let add_five = make_adder(5);
        let add_ten = make_adder(10);
        assert!(add_five(7) == 12, 0);
        assert!(add_ten(3) == 13, 1);
    }
}
