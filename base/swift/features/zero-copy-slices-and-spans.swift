let data = [10, 20, 30, 40, 50]
let middle = data[1..<4]
let total = middle.reduce(0, +)

let sharesAddress = data.withUnsafeBufferPointer { dataBuffer in
    middle.withUnsafeBufferPointer { sliceBuffer in
        sliceBuffer.baseAddress == dataBuffer.baseAddress?.advanced(by: 1)
    }
}

print(total)
print(sharesAddress)
