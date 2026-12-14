access(all) fun main(): [UInt8] {
    let highA: UInt8 = 250
    let highB: UInt8 = 20
    let clampedSum: UInt8 = highA.saturatingAdd(highB)

    let lowA: UInt8 = 5
    let lowB: UInt8 = 12
    let clampedDiff: UInt8 = lowA.saturatingSubtract(lowB)

    return [clampedSum, clampedDiff]
}
