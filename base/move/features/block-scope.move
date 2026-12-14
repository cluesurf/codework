module demo::block_scope {
    public fun block_scope_demo(): (u64, u64) {
        let total: u64 = 10;
        let inner_total = {
            let total: u64 = 25;
            total
        };
        (inner_total, total)
    }

    #[test]
    fun test_block_scope() {
        let (inner_total, outer_total) = block_scope_demo();
        assert!(inner_total == 25, 0);
        assert!(outer_total == 10, 1);
    }
}
