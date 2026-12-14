; Uniform parenthesized S-expressions for definition, branching, and calls
(def factorial (n)
  (if (<= n 1)
      1
      (* n (factorial (- n 1)))))

(prn (factorial 5))
