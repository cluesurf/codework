main() {
    let maskA: UInt8 = 0b1100
    let maskB: UInt8 = 0b1010
    let bitAnd = maskA & maskB
    let bitOr = maskA | maskB
    let bitXor = maskA ^ maskB
    let bitNot = (!maskA) & 0b1111
    println("and=${bitAnd}, or=${bitOr}, xor=${bitXor}, not=${bitNot}")
}
