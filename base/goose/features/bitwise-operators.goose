fn main() {
    let maskA: u8 = 0b1100;
    let maskB: u8 = 0b1010;
    let bitAnd = maskA & maskB; // 0b1000 (8)
    let bitOr = maskA | maskB; // 0b1110 (14)
    let bitXor = maskA ^ maskB; // 0b0110 (6)
    let bitNot = (~maskA) & 0b1111; // 0b0011 (3)
    print(bitAnd, " ", bitOr, " ", bitXor, " ", bitNot);
}
