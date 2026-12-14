(defn add-ten-locally [amount]
  (let [amount (+ amount 10)]
    amount))

(let [price 50
      updated (add-ten-locally price)]
  (println {:returned updated :caller-price price}))
