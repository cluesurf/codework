module demo::boolean_values {
    #[test]
    fun test_boolean_values() {
        let is_ready: bool = true;
        let has_error: bool = false;

        assert!(is_ready && !has_error, 0);
        assert!(!(!is_ready || has_error), 1);
        assert!(!(false || (3u64 > 5u64)), 2);
        // Move rejects integers like `if (1) {}`: conditions strictly require `bool`.
    }
}
