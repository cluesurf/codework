access(all) fun checkedAdd(_ a: UInt8, _ b: UInt8): UInt8? {
    if UInt8.max - a < b {
        return nil
    }
    // Plain `+` on UInt8 is checked by default and panics on overflow.
    return a + b
}

access(all) fun main(): [UInt8?] {
    return [
        checkedAdd(200, 50),
        checkedAdd(250, 10)
    ]
}
