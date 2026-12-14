(let [[head & tail] [10 20 30 40]]
  (assert (= head 10))
  (assert (= (vec tail) [20 30 40])))
