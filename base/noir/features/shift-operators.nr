#[test]
fn test_shift_operators() {
    let left_shift: i32 = 3 << 2;
    let arithmetic_right: i32 = -16 >> 2;
    let unsigned_bits: u32 = 0xFFFF_FFF0;
    let logical_right: u32 = unsigned_bits >> 2;

    assert_eq(left_shift, 12);
    assert_eq(arithmetic_right, -4);
    assert_eq(logical_right, 1_073_741_820);
}
