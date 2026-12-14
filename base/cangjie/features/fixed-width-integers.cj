main() {
    let small: Int8 = 127
    let port: UInt16 = 65535
    let counter: Int64 = 1_000_000_000_000
    println("Int8: value=${small}, bytes=${sizeOf<Int8>()}, max=${Int8.Max}")
    println("UInt16: value=${port}, bytes=${sizeOf<UInt16>()}, max=${UInt16.Max}")
    println("Int64: value=${counter}, bytes=${sizeOf<Int64>()}")
}
