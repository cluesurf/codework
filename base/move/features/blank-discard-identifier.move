module demo::blank_discard_identifier {
    public struct Pair<A, B>(A, B) has copy, drop;

    public fun second_value<A: drop, B>(pair: Pair<A, B>): B {
        let Pair(_, second) = pair;
        second
    }

    #[test]
    fun test_blank_discard() {
        assert!(second_value(Pair(10u64, 42u64)) == 42, 0);
        assert!(second_value(Pair(b"skip", b"keep")) == b"keep", 1);

        let (_, kept) = (10u64, 42u64);
        assert!(kept == 42, 2);
    }
}
