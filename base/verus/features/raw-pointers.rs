use vstd::prelude::*;

verus! {

#[verifier::external_body]
pub fn write_through_raw_ptr(target: &mut i32, value: i32)
    ensures
        *target == value,
{
    let ptr: *mut i32 = target as *mut i32;
    unsafe {
        *ptr = value;
    }
}

} // verus!

fn main() {
    let mut count: i32 = 10;
    write_through_raw_ptr(&mut count, 25);
    assert_eq!(count, 25);
}
