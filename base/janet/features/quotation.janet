(def form '(+ 1 2))

(print (tuple? form))         # true
(print (length form))         # 3
(print (= (first form) '+))   # true
(pp form)                     # (+ 1 2)
