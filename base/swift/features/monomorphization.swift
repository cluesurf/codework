@inlinable
func addPair<T: AdditiveArithmetic>(_ left: T, _ right: T) -> T {
    left + right
}

let sum32: Int32 = addPair(4, 7)
let sum64: Double = addPair(1.5, 3.0)
print(sum32, MemoryLayout<Int32>.size)
print(sum64, MemoryLayout<Double>.size)
