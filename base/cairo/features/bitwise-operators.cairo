fn main() {
    let mask_a: u8 = 0b1100_u8;
    let mask_b: u8 = 0b1010_u8;

    let both = mask_a & mask_b;
    let either = mask_a | mask_b;
    let exclusive = mask_a ^ mask_b;
    let inverted_nibble = (~mask_a) & 0b1111_u8;

    assert_eq!(both, 0b1000_u8);
    assert_eq!(either, 0b1110_u8);
    assert_eq!(exclusive, 0b0110_u8);
    assert_eq!(inverted_nibble, 0b0011_u8);
}
