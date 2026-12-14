(def mask-a 2r1100)
(def mask-b 2r1010)

(def and-bits (band mask-a mask-b))
(def or-bits (bor mask-a mask-b))
(def xor-bits (bxor mask-a mask-b))
(def masked-not (band (bnot mask-a) 2r1111))

(printf "and=%d or=%d xor=%d not=%d" and-bits or-bits xor-bits masked-not)
