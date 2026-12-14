module demo::literal_patterns {
    public fun http_label(code: u64): vector<u8> {
        match (code) {
            200 => b"ok",
            404 => b"not_found",
            500 => b"server_error",
            _ => b"other",
        }
    }

    #[test]
    fun test_literal_patterns() {
        assert!(http_label(200) == b"ok", 0);
        assert!(http_label(404) == b"not_found", 1);
        assert!(http_label(418) == b"other", 2);
    }
}
