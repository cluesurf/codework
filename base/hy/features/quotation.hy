(import hy)

(setv form '(+ 1 2))

(assert (= (len form) 3))
(assert (= (get form 0) (hy.models.Symbol "+")))
(print (len form))      ; => 3
(print (get form 0))    ; => hy.models.Symbol('+')
(print (hy.repr form))  ; => '(+ 1 2)
