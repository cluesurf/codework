module demo::unit_type {
    // Move represents the single-inhabitant unit type as the empty tuple `()`.
    public fun record_ping(): () {
        ()
    }

    public fun verify_unit(): bool {
        let () = record_ping();
        true
    }

    #[test]
    fun test_unit_type() {
        assert!(verify_unit(), 0);
    }
}
