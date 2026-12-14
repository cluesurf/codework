(def product-source "(* 6 7)")
(def arithmetic-source "(+ 10 (* 5 2))")

(print (eval-string product-source))    # 42
(print (eval-string arithmetic-source)) # 20
