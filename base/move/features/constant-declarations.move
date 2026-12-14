module demo::constant_declarations {
    const MAX_RETRIES: u64 = 3;

    public fun total_attempts(extra: u64): u64 {
        MAX_RETRIES + extra
    }

    #[test]
    fun test_constant_declaration() {
        assert!(total_attempts(2) == 5, 0);
    }
}
