(setv mask-a 0b1100)
(setv mask-b 0b1010)

(setv masked-and (& mask-a mask-b))
(setv masked-or (| mask-a mask-b))
(setv masked-xor (^ mask-a mask-b))
(setv masked-not (& (bnot mask-a) 0b1111))

(print masked-and masked-or masked-xor masked-not) ; => 8 14 6 3
