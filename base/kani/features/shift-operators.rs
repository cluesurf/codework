#[kani::proof]
fn verify_shift_operators() {
    let left_shifted: i32 = 3 << 2;
    let arithmetic_right: i32 = -16 >> 2;
    let logical_right: u32 = ((-16i32) as u32) >> 2;

    assert_eq!(left_shifted, 12);
    assert_eq!(arithmetic_right, -4);
    assert_eq!(logical_right, 1_073_741_820);
}
