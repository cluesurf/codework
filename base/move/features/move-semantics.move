module demo::move_semantics {
    use std::vector;

    public struct OwnedText has drop {
        bytes: vector<u8>,
    }

    public fun consume(text: OwnedText): u64 {
        let OwnedText { bytes } = text;
        vector::length(&bytes)
    }

    #[test]
    fun test_move_semantics() {
        let owned_text = OwnedText { bytes: b"hello" };
        let len = consume(move owned_text);
        // Reading `owned_text` after moving ownership fails at compile time.
        assert!(len == 5, 0);
    }
}
