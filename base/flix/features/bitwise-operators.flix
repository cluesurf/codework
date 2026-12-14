def main(): Unit \ IO =
    let maskA = 0xC; // 0b1100
    let maskB = 0xA; // 0b1010
    let andBits = Int32.bitwiseAnd(maskA, maskB);
    let orBits = Int32.bitwiseOr(maskA, maskB);
    let xorBits = Int32.bitwiseXor(maskA, maskB);
    let notA4Bit = Int32.bitwiseAnd(Int32.bitwiseNot(maskA), 0xF);
    println((andBits, orBits, xorBits, notA4Bit))
