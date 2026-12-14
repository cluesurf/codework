use vstd::prelude::*;

verus! {

pub fn saturating_add_u8(left: u8, right: u8) -> (result: u8)
    ensures
        left + right <= u8::MAX ==> result == (left + right) as u8,
        left + right > u8::MAX ==> result == u8::MAX,
{
    left.saturating_add(right)
}

pub fn saturating_sub_u8(left: u8, right: u8) -> (result: u8)
    ensures
        left >= right ==> result == (left - right) as u8,
        left < right ==> result == 0u8,
{
    left.saturating_sub(right)
}

} // verus!

fn main() {
    assert_eq!(saturating_add_u8(250, 20), 255);
    assert_eq!(saturating_sub_u8(5, 12), 0);
}
