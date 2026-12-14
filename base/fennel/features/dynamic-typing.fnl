(fn dynamic-sequence []
  (var slot 10)
  (local numeric-result (+ slot 5))
  (set slot "ten")
  (local text-length (length slot))
  [numeric-result text-length])

(local [first second] (dynamic-sequence))
(print first second)
