[indent=4]

init
    mask_a : uint = 0b1100
    mask_b : uint = 0b1010
    and_val : uint = mask_a & mask_b
    or_val : uint = mask_a | mask_b
    xor_val : uint = mask_a ^ mask_b
    not_val : uint = (~mask_a) & 0b1111
    print ("%u %u %u %u", and_val, or_val, xor_val, not_val)
