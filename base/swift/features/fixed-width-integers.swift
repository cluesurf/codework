let small: Int8 = 127
let port: UInt16 = 65535
let counter: Int64 = 1_000_000_000_000

print(MemoryLayout<Int8>.size, small, Int8.max)
print(MemoryLayout<UInt16>.size, port, UInt16.max)
print(MemoryLayout<Int64>.size, counter)
