// `move-analyzer` provides hover signature `public fun greet(name: String): String`,
// inline compiler diagnostics, and go-to-definition over LSP.
module demo::language_server {
    use std::string::{Self, String};

    public fun greet(name: String): String {
        let mut out = string::utf8(b"Hello, ");
        string::append(&mut out, name);
        string::append(&mut out, string::utf8(b"!"));
        out
    }

    #[test]
    fun test_greet() {
        assert!(greet(string::utf8(b"Ada")) == string::utf8(b"Hello, Ada!"), 0);
    }
}
