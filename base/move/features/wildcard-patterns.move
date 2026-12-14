module demo::wildcard_patterns {
    public struct Triple<A, B, C>(A, B, C) has copy, drop;

    public fun middle<A: drop, B, C: drop>(triple: Triple<A, B, C>): B {
        let Triple(_, y, _) = triple;
        y
    }

    #[test]
    fun test_wildcard_patterns() {
        assert!(middle(Triple(1u64, 42u64, 9u64)) == 42, 0);
        assert!(middle(Triple(b"a", b"b", b"c")) == b"b", 1);
    }
}
