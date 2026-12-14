module demo::trailing_commas {
    use std::vector;

    public fun join_two(
        first: vector<u8>,
        second: vector<u8>,
    ): vector<u8> {
        let mut out = first;
        vector::append(&mut out, b"-");
        vector::append(&mut out, second);
        out
    }

    #[test]
    fun test_trailing_commas() {
        let colors = vector[
            b"red",
            b"green",
            b"blue",
        ];
        assert!(vector::length(&colors) == 3, 0);
        assert!(join_two(b"red", b"blue",) == b"red-blue", 1);
    }
}
