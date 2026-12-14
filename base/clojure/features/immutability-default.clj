(let [base 10
      next-value (+ base 5)
      counter (atom 0)]
  (swap! counter inc)
  (swap! counter inc)
  (println {:base base :next next-value :count @counter}))
