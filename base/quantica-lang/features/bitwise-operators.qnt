fn main() {
    let mask_a: int = 0b1100;
    let mask_b: int = 0b1010;
    let both: int = mask_a & mask_b;
    let either: int = mask_a | mask_b;
    let exclusive: int = mask_a ^ mask_b;
    let inverted_nibble: int = (~mask_a) & 0b1111;
    print((both, either, exclusive, inverted_nibble));
}
