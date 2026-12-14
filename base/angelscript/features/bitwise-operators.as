void main() {
    uint8 maskA = 0b1100;
    uint8 maskB = 0b1010;
    uint8 band = maskA & maskB;   // 8
    uint8 bor = maskA | maskB;    // 14
    uint8 bxor = maskA ^ maskB;   // 6
    uint8 bnot = (~maskA) & 0x0F; // 3
    print(band + " " + bor + " " + bxor + " " + bnot + "\n");
}
