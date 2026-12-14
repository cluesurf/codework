(macro factorial-const [limit]
  (var product 1)
  (for [index 2 limit]
    (set product (* product index)))
  product)

;; Evaluates `factorial(6)` during macro expansion and embeds `720` directly.
(local fact-6 (factorial-const 6))

(print fact-6)
