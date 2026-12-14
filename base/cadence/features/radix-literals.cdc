access(all) fun main(): Bool {
    let fromBinary: Int = 0b101010
    let fromOctal: Int = 0o52
    let fromHex: Int = 0x2A
    return fromBinary == 42 && fromOctal == 42 && fromHex == 42
}
