(defn atomic-transfer [initial-savings initial-checking amount]
  (let [savings (ref initial-savings)
        checking (ref initial-checking)
        reader (future (dosync (+ @savings @checking)))]
    (dosync
      (alter savings - amount)
      (alter checking + amount))
    {:balances [@savings @checking]
     :observed-sum @reader}))

(println (atomic-transfer 100 50 30))
;; => {:balances [70 80], :observed-sum 150}
