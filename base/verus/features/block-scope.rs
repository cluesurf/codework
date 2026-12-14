use vstd::prelude::*;

verus! {

pub fn block_scope_demo() -> (result: (i32, i32))
    ensures
        result == (25, 10),
{
    let total: i32 = 10;
    let inner_total: i32 = {
        let total: i32 = 25;
        total
    };
    (inner_total, total)
}

} // verus!

fn main() {
    assert_eq!(block_scope_demo(), (25, 10));
}
