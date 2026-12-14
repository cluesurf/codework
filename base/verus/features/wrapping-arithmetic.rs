use vstd::prelude::*;

verus! {

pub fn wrapping_add_u8(left: u8, right: u8) -> (result: u8)
    ensures
        result as int == (left as int + right as int) % 256,
{
    left.wrapping_add(right)
}

pub fn wrapping_sub_u8(left: u8, right: u8) -> (result: u8)
    ensures
        result as int == (left as int - right as int + 256) % 256,
{
    left.wrapping_sub(right)
}

} // verus!

fn main() {
    assert_eq!(wrapping_add_u8(250, 10), 4);
    assert_eq!(wrapping_sub_u8(2, 5), 253);
}
