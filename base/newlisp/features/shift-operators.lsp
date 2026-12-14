(set 'left-val (<< 3 2))
(set 'arith-right (>> -16 2))
(set 'logical-right (>> (& -16 0xFFFFFFFF) 2))

(println (list left-val arith-right logical-right))
