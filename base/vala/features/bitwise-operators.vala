void main () {
    uint mask_a = 0b1100;
    uint mask_b = 0b1010;

    uint and_bits = mask_a & mask_b;
    uint or_bits = mask_a | mask_b;
    uint xor_bits = mask_a ^ mask_b;
    uint not_a = (~mask_a) & 0b1111;

    print ("and=%u or=%u xor=%u not=%u\n", and_bits, or_bits, xor_bits, not_a);
}
