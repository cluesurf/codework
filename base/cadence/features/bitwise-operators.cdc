access(all) fun main(): [UInt8] {
    let maskA: UInt8 = 0b1100
    let maskB: UInt8 = 0b1010

    let andResult: UInt8 = maskA & maskB
    let orResult: UInt8 = maskA | maskB
    let xorResult: UInt8 = maskA ^ maskB
    let notFourBit: UInt8 = maskA ^ 0b1111
    return [andResult, orResult, xorResult, notFourBit]
}
