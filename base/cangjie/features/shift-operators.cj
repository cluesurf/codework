@OverflowWrapping
func unsignedRightShift32(value: Int32, shift: UInt32): UInt32 {
    return UInt32(value) >> shift
}

main() {
    let leftShifted: Int32 = 3 << 2
    let arithmeticRight: Int32 = -16 >> 2
    let logicalRight: UInt32 = unsignedRightShift32(-16, 2)
    println("left=${leftShifted}, arithmetic=${arithmeticRight}, logical=${logicalRight}")
}
