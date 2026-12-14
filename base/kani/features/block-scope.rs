fn block_scope_demo() -> (i32, i32) {
    let total = 10;
    let inner_total = {
        let total = 25;
        total
    };
    (inner_total, total)
}

#[kani::proof]
fn verify_block_scope() {
    assert_eq!(block_scope_demo(), (25, 10));
}
