let halfSize = MemoryLayout<Float16>.size
let left: Float16 = 1.5
let right: Float16 = 2.25
let sum = left + right
let quantized: Float16 = 1000.5

print(halfSize, sum, quantized)
