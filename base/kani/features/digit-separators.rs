#[kani::proof]
fn verify_digit_separators() {
    let million: u32 = 1_000_000;
    let mask: u16 = 0b1111_0000_1010_0101;
    assert_eq!(million, 1000000);
    assert_eq!(mask, 0xF0A5);
}
