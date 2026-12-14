module demo::json_parser {
    public fun parse(_input: vector<u8>): vector<u8> {
        b"json_ok"
    }
}

module demo::toml_parser {
    public fun parse(_input: vector<u8>): vector<u8> {
        b"toml_ok"
    }
}

module demo::parser_app {
    use demo::json_parser::parse as parse_json;
    use demo::toml_parser::parse as parse_toml;

    #[test]
    fun test_import_aliases() {
        assert!(parse_json(b"{}") == b"json_ok", 0);
        assert!(parse_toml(b"a = 1") == b"toml_ok", 1);
    }
}
