use vstd::prelude::*;

verus! {

pub fn checked_add_u8(left: u8, right: u8) -> (result: Option<u8>)
    ensures
        left + right <= u8::MAX ==> result == Some((left + right) as u8),
        left + right > u8::MAX ==> result == None::<u8>,
{
    left.checked_add(right)
}

} // verus!

fn main() {
    assert_eq!(checked_add_u8(200, 50), Some(250));
    assert_eq!(checked_add_u8(250, 10), None);
}
