(let [base [1 2 3]
      next-vec (conj base 4)]
  (assert (= base [1 2 3]))
  (assert (= next-vec [1 2 3 4])))
