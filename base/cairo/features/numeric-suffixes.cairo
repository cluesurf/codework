// Cairo binds exact integer and field types at the literal with `_<type>` suffixes.
// Because Cairo has no IEEE-754 floats, fractional ratios use fixed-point integers (500 = 0.500).
fn main() {
    let small = 255_u8;
    let wide = 1000_i64;
    let ratio_millis = 500_u32;
    let field_element = 42_felt252;

    assert_eq!(small, 255_u8);
    assert_eq!(wide, 1000_i64);
    assert_eq!(ratio_millis, 500_u32);
    assert_eq!(field_element, 42_felt252);
}
