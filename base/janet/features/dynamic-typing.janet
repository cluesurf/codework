(defn dynamic-sequence []
  (var slot 10)
  (def numeric-sum (+ slot 5))
  (set slot "ten")
  (def text-length (length slot))
  [numeric-sum text-length])

(pp (dynamic-sequence)) # (15 3)
