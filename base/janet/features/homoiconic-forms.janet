(def expression '(+ 2 3))
(def operator (first expression))
(def transformed (tuple '* ;(tuple/slice expression 1)))

(print (= operator '+))    # true
(print (eval transformed)) # 6
