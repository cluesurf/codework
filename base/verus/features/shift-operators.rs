use vstd::prelude::*;

verus! {

pub fn shift_examples() -> (results: (i32, i32, u32))
    ensures
        results == (12i32, -4i32, 1073741820u32),
{
    let left_shifted: i32 = 3i32 << 2;
    let arith_right: i32 = (-16i32) >> 2;
    let logical_right: u32 = ((-16i32) as u32) >> 2;
    assert(left_shifted == 12i32 && arith_right == -4i32 && logical_right == 1073741820u32)
        by (bit_vector)
        requires
            left_shifted == 3i32 << 2,
            arith_right == (-16i32) >> 2,
            logical_right == ((-16i32) as u32) >> 2,
    ;
    (left_shifted, arith_right, logical_right)
}

} // verus!

fn main() {
    assert_eq!(shift_examples(), (12, -4, 1073741820));
}
