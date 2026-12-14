(import (scheme base)
        (scheme write)
        (srfi 151))

(define mask-a #b1100)
(define mask-b #b1010)

(define and-result (bitwise-and mask-a mask-b))
(define or-result (bitwise-ior mask-a mask-b))
(define xor-result (bitwise-xor mask-a mask-b))
(define not-result (bitwise-and (bitwise-not mask-a) #b1111))

(display (list and-result or-result xor-result not-result))
(newline)
