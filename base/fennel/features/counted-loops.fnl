(fn sum-squares [start stop]
  (var total 0)
  (for [index start stop 1]
    (set total (+ total (* index index))))
  total)

(print (sum-squares 1 5))
(print (sum-squares 1 3))
