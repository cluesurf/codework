fn mask_operations() -> (int, int, int, int) {
    let mask_a = 0b1100;
    let mask_b = 0b1010;
    let and_bits = mask_a & mask_b;
    let or_bits = mask_a | mask_b;
    let xor_bits = mask_a ^ mask_b;
    let not_bits = (~mask_a) & 0b1111;
    return (and_bits, or_bits, xor_bits, not_bits);
}
