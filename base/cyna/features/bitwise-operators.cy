fn main(): i32 {
    const mask_a: u8 = 0b1100;
    const mask_b: u8 = 0b1010;
    const both: u8 = mask_a & mask_b;
    const either: u8 = mask_a | mask_b;
    const diff: u8 = mask_a ^ mask_b;
    const flipped: u8 = (~mask_a) & 0b1111;
    return if both == 8 && either == 14 && diff == 6 && flipped == 3 { 0 } else { 1 };
}
