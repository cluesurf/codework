fn checked_add(left: u8, right: u8) -> Option<u8> {
    if left <= (255 - right) {
        Option::some(left + right)
    } else {
        Option::none()
    }
}

#[test]
fn test_checked_add_safe() {
    assert_eq(checked_add(200, 50), Option::some(250));
    assert_eq(checked_add(250, 10), Option::none());
}

#[test(should_fail)]
fn test_builtin_u8_overflow_traps() {
    let a: u8 = 250;
    let b: u8 = 10;
    let _ = a + b;
}
