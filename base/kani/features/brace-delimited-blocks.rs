fn clamp(value: i32, low: i32, high: i32) -> i32 {
    if value < low {
        return low;
    }
    if value > high {
        return high;
    }
    value
}

#[kani::proof]
fn verify_clamp() {
    assert_eq!(clamp(15, 0, 10), 10);
    assert_eq!(clamp(-3, 0, 10), 0);
    assert_eq!(clamp(7, 0, 10), 7);

    let value: i32 = kani::any();
    let result = clamp(value, 0, 10);
    assert!((0..=10).contains(&result));
}
