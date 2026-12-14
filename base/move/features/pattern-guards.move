module demo::pattern_guards {
    public struct Pair(u64, u64) has copy, drop;

    public fun compare_pair(pair: Pair): vector<u8> {
        match (pair) {
            Pair(x, y) if (x == y) => b"equal",
            Pair(x, y) if (x > y) => b"greater",
            _ => b"less",
        }
    }

    #[test]
    fun test_pattern_guards() {
        assert!(compare_pair(Pair(3, 3)) == b"equal", 0);
        assert!(compare_pair(Pair(5, 2)) == b"greater", 1);
        assert!(compare_pair(Pair(1, 4)) == b"less", 2);
    }
}
