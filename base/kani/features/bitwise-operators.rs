#[kani::proof]
fn verify_bitwise_operators() {
    let mask_a: u8 = 0b1100;
    let mask_b: u8 = 0b1010;

    assert_eq!(mask_a & mask_b, 0b1000);
    assert_eq!(mask_a | mask_b, 0b1110);
    assert_eq!(mask_a ^ mask_b, 0b0110);
    assert_eq!((!mask_a) & 0b1111, 0b0011);
}
