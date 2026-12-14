fn clamp(value: i32, low: i32, high: i32) -> i32 {
    if value < low {
        low
    } else if value > high {
        high
    } else {
        value
    }
}

#[test]
fn test_clamp() {
    assert_eq(clamp(15, 0, 10), 10);
    assert_eq(clamp(-3, 0, 10), 0);
    assert_eq(clamp(7, 0, 10), 7);
}
