use vstd::prelude::*;

verus! {

pub const BASE: i32 = 10;

pub fn add_base(x: i32) -> (result: i32)
    requires
        i32::MIN + 10 <= x <= i32::MAX - 10,
    ensures
        result == x + BASE,
{
    x + BASE
}

pub fn caller_with_local_base() -> (result: i32)
    ensures
        result == 15,
{
    let _base: i32 = 100;
    add_base(5)
}

} // verus!

fn main() {
    assert_eq!(caller_with_local_base(), 15);
}
