(def sum-to (n (o acc 0))
  (if (is n 0)
      acc
      (sum-to (- n 1) (+ acc n))))

(prn (sum-to 100000))
