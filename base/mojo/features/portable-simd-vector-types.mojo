fn main():
    var left = SIMD[DType.float32, 4](1.0, 2.0, 3.0, 4.0)
    var right = SIMD[DType.float32, 4](5.0, 6.0, 7.0, 8.0)
    var total = left + right
    print(total)
