use vstd::prelude::*;

verus! {

pub fn safe_div(a: i64, b: i64) -> (quotient: i64)
    requires
        b != 0,
        !(a == i64::MIN && b == -1),
    ensures
        quotient == a / b,
{
    a / b
}

pub fn guarded_div(a: i64, b: i64) -> (quotient: Option<i64>)
    requires
        !(a == i64::MIN && b == -1),
    ensures
        b != 0 ==> quotient == Some(a / b),
        b == 0 ==> quotient == None::<i64>,
{
    if b != 0 {
        Some(safe_div(a, b))
    } else {
        None
    }
}

} // verus!

fn main() {
    assert_eq!(guarded_div(10, 2), Some(5));
    assert_eq!(guarded_div(10, 0), None);
}
