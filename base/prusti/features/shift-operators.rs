fn main() {
    let left_shifted = 3i32 << 2;
    let arithmetic_right = -16i32 >> 2;
    let logical_right = ((-16i32) as u32) >> 2;
    assert_eq!(left_shifted, 12);
    assert_eq!(arithmetic_right, -4);
    assert_eq!(logical_right, 1_073_741_820);
}
