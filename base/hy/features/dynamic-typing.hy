(defn dynamic-sequence []
  (setv slot 10)
  (setv added (+ slot 5))
  (setv slot "ten")
  (setv length (len slot))
  [added length])

(print (dynamic-sequence)) ; => [15, 3]
