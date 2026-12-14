use vstd::prelude::*;

verus! {

pub fn parse_pair(opt: Option<i32>) -> (result: i32)
    requires
        match opt {
            Some(v) => i32::MIN / 2 <= v <= i32::MAX / 2,
            None => true,
        },
    ensures
        match opt {
            Some(v) => result == v * 2,
            None => result == 0,
        },
{
    let Some(value) = opt else {
        return 0;
    };
    value * 2
}

} // verus!

fn main() {
    assert_eq!(parse_pair(Some(21)), 42);
    assert_eq!(parse_pair(None), 0);
}
