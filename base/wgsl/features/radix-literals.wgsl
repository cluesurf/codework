fn verifyRadixLiterals() -> bool {
    let decimalVal: u32 = 42u;
    let hexVal: u32 = 0x2Au;
    let binaryBits: u32 = (1u << 5u) | (1u << 3u) | (1u << 1u);
    let octalBits: u32 = (5u << 3u) | 2u;
    return (decimalVal == hexVal) && (hexVal == binaryBits) && (binaryBits == octalBits);
}
