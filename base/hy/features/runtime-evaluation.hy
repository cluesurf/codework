(import hy)

(defn eval-source [source]
  (hy.eval (hy.read source)))

(setv product (eval-source "(* 6 7)"))
(setv combined (eval-source "(+ 10 (* 5 2))"))

(print product)  ; => 42
(print combined) ; => 20
