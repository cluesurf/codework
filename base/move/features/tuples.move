module demo::tuples {
    // Move supports multi-value tuple expressions and Move 2024 positional structs.
    public struct Pair(vector<u8>, u64) has copy, drop;

    public fun make_record(): (vector<u8>, u64) {
        (b"Ada", 1843)
    }

    #[test]
    fun test_tuples() {
        let (first, second) = make_record();
        assert!(first == b"Ada" && second == 1843, 0);

        let packed = Pair(b"Ada", 1843);
        assert!(packed.0 == b"Ada" && packed.1 == 1843, 1);
    }
}
