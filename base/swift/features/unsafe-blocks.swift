func readUnchecked(_ items: [Int], at index: Int) -> Int {
    items.withUnsafeBufferPointer { buffer in
        guard let base = buffer.baseAddress else {
            preconditionFailure("empty buffer")
        }
        return base.advanced(by: index).pointee
    }
}

let items = [10, 20, 30]
print(readUnchecked(items, at: 2))
// Outside an UnsafeBufferPointer boundary, raw pointer arithmetic is rejected.
