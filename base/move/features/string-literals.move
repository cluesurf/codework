module demo::string_literals {
    use std::string;

    #[test]
    fun test_string_literal_escapes() {
        let greeting = string::utf8(b"Hello, \"world\"\n");
        let bytes = string::bytes(&greeting);

        assert!(string::length(&greeting) == 15, 0);
        assert!(bytes[7] == 34, 1);
        assert!(bytes[14] == 10, 2);
    }
}
