fn main():
    var mask_a = 0b1100
    var mask_b = 0b1010
    print(mask_a & mask_b)
    print(mask_a | mask_b)
    print(mask_a ^ mask_b)
    print((~mask_a) & 0b1111)
