(defn eval-source [source]
  (eval (read-string source)))

(def product (eval-source "(* 6 7)"))
(def combined (eval-source "(+ 10 (* 5 2))"))

(println product)  ; => 42
(println combined) ; => 20
