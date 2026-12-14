(setv left-shifted (<< 3 2))
(setv arithmetic-right (>> -16 2))
(setv logical-right-32 (>> (& -16 0xFFFFFFFF) 2))

(assert (= left-shifted 12))
(assert (= arithmetic-right -4))
(assert (= logical-right-32 1073741820))
(print left-shifted arithmetic-right logical-right-32)
