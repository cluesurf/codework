access(all) fun main(): [Int] {
    let small: Int8 = 127
    let port: UInt16 = 65535
    let counter: Int64 = 1_000_000_000_000

    let smallBytes = small.toBigEndianBytes().length
    let portBytes = port.toBigEndianBytes().length
    let counterBytes = counter.toBigEndianBytes().length
    return [smallBytes, portBytes, counterBytes]
}
