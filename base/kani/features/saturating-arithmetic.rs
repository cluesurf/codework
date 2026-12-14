#[kani::proof]
fn verify_saturating_arithmetic() {
    assert_eq!(250u8.saturating_add(20), 255);
    assert_eq!(5u8.saturating_sub(12), 0);

    let left: u8 = kani::any();
    let right: u8 = kani::any();
    assert!(left.saturating_add(right) >= left);
    assert!(left.saturating_sub(right) <= left);
}
