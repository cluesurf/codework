use vstd::prelude::*;

verus! {

pub fn bitwise_ops() -> (results: (u8, u8, u8, u8))
    ensures
        results == (8u8, 14u8, 6u8, 3u8),
{
    let mask_a: u8 = 0b1100;
    let mask_b: u8 = 0b1010;
    let and_res: u8 = mask_a & mask_b;
    let or_res: u8 = mask_a | mask_b;
    let xor_res: u8 = mask_a ^ mask_b;
    let not_res: u8 = (!mask_a) & 0b1111;
    assert(and_res == 8u8 && or_res == 14u8 && xor_res == 6u8 && not_res == 3u8) by (bit_vector)
        requires
            mask_a == 0b1100u8,
            mask_b == 0b1010u8,
            and_res == mask_a & mask_b,
            or_res == mask_a | mask_b,
            xor_res == mask_a ^ mask_b,
            not_res == (!mask_a) & 0b1111u8,
    ;
    (and_res, or_res, xor_res, not_res)
}

} // verus!

fn main() {
    assert_eq!(bitwise_ops(), (0b1000, 0b1110, 0b0110, 0b0011));
}
