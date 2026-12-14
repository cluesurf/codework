use std::mem::size_of;
use std::ops::Add;
use vstd::prelude::*;

verus! {

pub fn identity<T>(value: T) -> (result: T)
    ensures
        result == value,
{
    value
}

} // verus!

pub fn add_pair<T: Add<Output = T>>(left: T, right: T) -> T {
    left + right
}

fn main() {
    let sum_i32 = add_pair::<i32>(4, 7);
    let sum_f64 = add_pair::<f64>(1.5, 3.0);
    assert_eq!(identity(sum_i32), 11);
    assert_eq!(size_of::<i32>(), 4);
    assert_eq!(sum_f64, 4.5);
    assert_eq!(size_of::<f64>(), 8);
}
