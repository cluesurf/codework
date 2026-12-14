(fn sum-all [...]
  (accumulate [total 0 _ value (ipairs [...])]
    (+ total value)))

(print (sum-all 1 2 3 4))
(print (sum-all))
