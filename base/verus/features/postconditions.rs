use vstd::prelude::*;

verus! {

pub fn abs_val(x: i64) -> (result: i64)
    requires
        x > i64::MIN,
    ensures
        result >= 0 && (result == x || result == -x),
{
    if x < 0 {
        -x
    } else {
        x
    }
}

} // verus!

fn main() {
    assert_eq!(abs_val(-7), 7);
    assert_eq!(abs_val(4), 4);
}
