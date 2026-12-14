(def expr '(+ 2 3))

(let [op (first expr)
      rewritten (cons '* (rest expr))
      eval-form (fn [[sym a b]] (case sym + (+ a b) * (* a b)))]
  (assert (= op '+))
  (assert (= rewritten '(* 2 3)))
  (assert (= (eval-form rewritten) 6)))
