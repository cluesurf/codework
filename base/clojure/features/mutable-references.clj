(defn add-five [cell]
  (swap! cell + 5))

(let [total (atom 10)]
  (add-five total)
  (println @total)) ; => 15
