use vstd::prelude::*;

verus! {

pub fn clamp(value: i32, low: i32, high: i32) -> (result: i32)
    requires
        low <= high,
    ensures
        low <= result <= high,
        value < low ==> result == low,
        value > high ==> result == high,
        low <= value <= high ==> result == value,
{
    if value < low {
        return low;
    }
    if value > high {
        return high;
    }
    value
}

} // verus!

fn main() {
    assert_eq!(clamp(15, 0, 10), 10);
    assert_eq!(clamp(-3, 0, 10), 0);
    assert_eq!(clamp(7, 0, 10), 7);
}
