(defn sum-to [remaining accumulator]
  (if (<= remaining 0)
    accumulator
    (sum-to (- remaining 1) (+ accumulator remaining))))

(print (sum-to 100_000 0)) # 5000050000
