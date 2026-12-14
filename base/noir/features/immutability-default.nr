#[test]
fn test_immutability_default() {
    let base: u32 = 10;
    let next: u32 = base + 5;
    // base = 20; // compile error: cannot assign to immutable variable `base`

    let mut count: u32 = 0;
    count += 1;
    count += 1;

    assert_eq(base, 10);
    assert_eq(next, 15);
    assert_eq(count, 2);
}
