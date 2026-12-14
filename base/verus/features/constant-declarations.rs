use vstd::prelude::*;

verus! {

pub const MAX_RETRIES: u32 = 3;

pub fn total_attempts(extra: u32) -> (result: u32)
    requires
        extra <= u32::MAX - MAX_RETRIES,
    ensures
        result == MAX_RETRIES + extra,
{
    MAX_RETRIES + extra
}

} // verus!

fn main() {
    assert_eq!(total_attempts(2), 5);
}
