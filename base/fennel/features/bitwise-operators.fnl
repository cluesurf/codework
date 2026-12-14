(local mask-a 0x0c) ; 0b1100
(local mask-b 0x0a) ; 0b1010

(local bit-and (band mask-a mask-b))
(local bit-or (bor mask-a mask-b))
(local bit-xor (bxor mask-a mask-b))
(local bit-not-4 (band (bnot mask-a) 0x0f))

(print bit-and bit-or bit-xor bit-not-4)
