#[kani::proof]
fn verify_wrapping_arithmetic() {
    assert_eq!(250u8.wrapping_add(10), 4);
    assert_eq!(2u8.wrapping_sub(5), 253);

    let left: u8 = kani::any();
    let right: u8 = kani::any();
    assert_eq!(left.wrapping_add(right), right.wrapping_add(left));
}
