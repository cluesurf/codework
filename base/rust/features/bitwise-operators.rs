fn main() {
    let mask_a: u8 = 0b1100;
    let mask_b: u8 = 0b1010;
    let bitwise_and = mask_a & mask_b;
    let bitwise_or = mask_a | mask_b;
    let bitwise_xor = mask_a ^ mask_b;
    let masked_not = (!mask_a) & 0b1111;
    assert_eq!((bitwise_and, bitwise_or, bitwise_xor, masked_not), (8, 14, 6, 3));
    println!("{bitwise_and} {bitwise_or} {bitwise_xor} {masked_not}");
}
