#!/usr/bin/env ksh
(( mask_a = 2#1100, mask_b = 2#1010 ))
(( bit_and = mask_a & mask_b ))
(( bit_or  = mask_a | mask_b ))
(( bit_xor = mask_a ^ mask_b ))
(( bit_not = ~mask_a & 2#1111 ))
print "$bit_and $bit_or $bit_xor $bit_not"
