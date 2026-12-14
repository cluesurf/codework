(def mask-a 2r1100)
(def mask-b 2r1010)

(println (bit-and mask-a mask-b))           ; => 8  (2r1000)
(println (bit-or mask-a mask-b))            ; => 14 (2r1110)
(println (bit-xor mask-a mask-b))           ; => 6  (2r0110)
(println (bit-and (bit-not mask-a) 2r1111)) ; => 3  (2r0011)
