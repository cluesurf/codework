mask_a <- strtoi("1100", base = 2L)
mask_b <- strtoi("1010", base = 2L)
low_nibble <- 0x0FL

and_bits <- bitwAnd(mask_a, mask_b)
or_bits <- bitwOr(mask_a, mask_b)
xor_bits <- bitwXor(mask_a, mask_b)
not_bits <- bitwAnd(bitwNot(mask_a), low_nibble)

print(c(and = and_bits, or = or_bits, xor = xor_bits, not = not_bits))
