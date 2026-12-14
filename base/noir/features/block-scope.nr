fn block_scope_demo() -> (u32, u32) {
    let total: u32 = 10;
    let inner_total: u32 = {
        let total: u32 = 25;
        total
    };
    (inner_total, total)
}

#[test]
fn test_block_scope() {
    assert_eq(block_scope_demo(), (25, 10));
}
