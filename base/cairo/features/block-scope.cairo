fn block_scope_demo() -> (i32, i32) {
    let total: i32 = 10;
    let inner_total = {
        let total: i32 = 25;
        total
    };
    (inner_total, total)
}

fn main() {
    assert_eq!(block_scope_demo(), (25, 10));
}
