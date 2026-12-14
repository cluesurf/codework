fn main() {
    let wrapped_sum = 250_u8.wrapping_add(10);
    let wrapped_difference = 2_u8.wrapping_sub(5);
    assert_eq!(wrapped_sum, 4);
    assert_eq!(wrapped_difference, 253);
    println!("{wrapped_sum} {wrapped_difference}");
}
