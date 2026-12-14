(def left-shifted (bit-shift-left 3 2))
(def arith-right (bit-shift-right -16 2))
(def logical-right (unsigned-bit-shift-right (bit-and -16 0xFFFFFFFF) 2))

(println left-shifted)  ; => 12
(println arith-right)   ; => -4
(println logical-right) ; => 1073741820
