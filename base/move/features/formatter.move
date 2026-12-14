// Format Move source files canonically with `aptos move fmt` (`movefmt`)
// or `prettier --plugin=prettier-plugin-move --write sources/`.
module demo::formatter {
    use std::string::{Self, String};

    public fun greet(name: String): String {
        let mut out = string::utf8(b"Hello, ");
        string::append(&mut out, name);
        string::append(&mut out, string::utf8(b"!"));
        out
    }

    #[test]
    fun test_formatted_greet() {
        assert!(greet(string::utf8(b"Ada")) == string::utf8(b"Hello, Ada!"), 0);
    }
}
