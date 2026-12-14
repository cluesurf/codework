module demo::lexical_scope {
    const BASE: u64 = 10;

    public fun add_base(x: u64): u64 {
        x + BASE
    }

    public fun call_with_local_base(): u64 {
        let base: u64 = 100;
        let _ = base;
        // `add_base` resolves its lexical `BASE` (10), not the caller's local `base`.
        add_base(5)
    }

    #[test]
    fun test_lexical_scope() {
        assert!(call_with_local_base() == 15, 0);
    }
}
