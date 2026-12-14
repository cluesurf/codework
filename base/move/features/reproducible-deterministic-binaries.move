// Compile twice across separate directories with source metadata omitted:
// `aptos move compile --included-artifacts none` (or `sui move build`)
// produces bit-for-bit identical `.mv` bytecode modules with matching SHA-256 digests.
module demo::reproducible_hello {
    public fun hello(): vector<u8> {
        b"Hello, Ada!"
    }

    #[test]
    fun test_reproducible_hello() {
        assert!(hello() == b"Hello, Ada!", 0);
    }
}
