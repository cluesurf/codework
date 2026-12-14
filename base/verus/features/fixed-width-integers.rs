use std::mem::size_of;
use vstd::prelude::*;

verus! {

pub fn fixed_width_bounds() -> (values: (i8, u16, i64))
    ensures
        values.0 == i8::MAX,
        values.1 == u16::MAX,
        values.2 == 1_000_000_000_000i64,
{
    let small: i8 = 127;
    let port: u16 = 65535;
    let counter: i64 = 1_000_000_000_000;
    (small, port, counter)
}

} // verus!

fn main() {
    let (small, port, counter) = fixed_width_bounds();
    assert_eq!((size_of::<i8>(), small), (1, 127));
    assert_eq!((size_of::<u16>(), port), (2, 65535));
    assert_eq!((size_of::<i64>(), counter), (8, 1_000_000_000_000));
}
