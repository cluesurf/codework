#[kani::proof]
fn verify_checked_arithmetic() {
    assert_eq!(200u8.checked_add(50), Some(250));
    assert_eq!(250u8.checked_add(10), None);

    let left: u8 = kani::any();
    let right: u8 = kani::any();
    let wide = (left as u16) + (right as u16);
    assert_eq!(left.checked_add(right).is_some(), wide <= u8::MAX as u16);
}
