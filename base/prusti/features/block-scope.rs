use prusti_contracts::*;

#[pure]
#[ensures(result.0 == 25 && result.1 == 10)]
fn block_scope_demo() -> (i32, i32) {
    let total = 10;
    let inner_total = {
        let total = 25;
        total
    };
    (inner_total, total)
}

fn main() {
    assert_eq!(block_scope_demo(), (25, 10));
}
