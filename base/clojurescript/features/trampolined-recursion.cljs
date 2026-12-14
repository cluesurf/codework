(defn sum-to [n acc]
  (if (zero? n)
    acc
    (recur (dec n) (+ acc n))))

(assert (= (sum-to 100000 0) 5000050000))
