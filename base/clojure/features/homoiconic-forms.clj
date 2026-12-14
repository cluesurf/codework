(def expr '(+ 2 3))
(def transformed (cons '* (rest expr)))

(println (first expr))       ; => +
(println transformed)        ; => (* 2 3)
(println (eval transformed)) ; => 6
