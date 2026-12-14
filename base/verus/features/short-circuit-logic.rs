use vstd::prelude::*;

verus! {

pub fn safe_divides(divisor: i64, dividend: i64) -> (result: bool)
    requires
        !(dividend == i64::MIN && divisor == -1),
    ensures
        result == (divisor != 0 && dividend % divisor == 0),
{
    divisor != 0 && (dividend % divisor == 0)
}

pub fn probe_side_effect(probe_count: &mut usize) -> (flag: bool)
    requires
        *old(probe_count) < usize::MAX,
    ensures
        *probe_count == *old(probe_count) + 1,
        flag,
{
    *probe_count = *probe_count + 1;
    true
}

} // verus!

fn main() {
    let mut probe_count = 0usize;
    assert!(!safe_divides(0, 10));
    assert!(true || probe_side_effect(&mut probe_count));
    assert_eq!(probe_count, 0);
}
