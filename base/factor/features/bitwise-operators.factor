USING: math prettyprint ;
IN: bitwise-operators

CONSTANT: mask-a 0b1100
CONSTANT: mask-b 0b1010

mask-a mask-b bitand .         ! 8  (0b1000)
mask-a mask-b bitor .          ! 14 (0b1110)
mask-a mask-b bitxor .         ! 6  (0b0110)
mask-a bitnot 0b1111 bitand .  ! 3  (0b0011)
