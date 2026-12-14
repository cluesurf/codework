from std.memory import bitcast


fn main():
    var left_shifted = Int32(3) << 2
    var arithmetic_right = Int32(-16) >> 2
    var unsigned_bits = bitcast[DType.uint32](Int32(-16))
    var logical_right = unsigned_bits >> 2
    print(left_shifted, arithmetic_right, logical_right)
