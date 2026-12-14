(let [base 10
      next-value (+ base 5)
      counter (atom 0)]
  (swap! counter inc)
  (swap! counter inc)
  (assert (= [base next-value @counter] [10 15 2])))
