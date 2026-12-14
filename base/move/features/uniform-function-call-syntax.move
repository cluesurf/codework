module demo::uniform_function_call_syntax {
    use std::string::{Self, String};
    use std::vector;

    use fun shout as String.shout;

    public fun shout(text: String): String {
        let bytes = *string::bytes(&text);
        let mut out = vector::empty<u8>();
        let mut i = 0;
        let len = vector::length(&bytes);
        while (i < len) {
            let b = bytes[i];
            let upper = if (b >= 97 && b <= 122) { b - 32 } else { b };
            vector::push_back(&mut out, upper);
            i = i + 1;
        };
        vector::push_back(&mut out, 33);
        string::utf8(out)
    }

    #[test]
    fun test_method_call() {
        let text = string::utf8(b"hello");
        assert!(text.shout() == string::utf8(b"HELLO!"), 0);
    }
}
