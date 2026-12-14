from std.bit import pop_count, count_leading_zeros, rotate_bits_left


fn inspect_bits(value: UInt32) -> Tuple[UInt32, UInt32, UInt32]:
    var ones = pop_count(value)
    var leading = count_leading_zeros(value)
    var rotated = rotate_bits_left(value, UInt32(4))
    return (ones, leading, rotated)


fn main():
    var ones, leading, rotated = inspect_bits(UInt32(0x000000F5))
    print(ones, leading, rotated)
