access(all) fun main(): [Int] {
    let left: Int32 = 3 << 2
    let arithRight: Int32 = -16 >> 2

    // Unsigned UInt32 right shift fills leading bits with zeros.
    let unsignedBits: UInt32 = 0xFFFFFFF0
    let logicRight: UInt32 = unsignedBits >> 2
    return [Int(left), Int(arithRight), Int(logicRight)]
}
