(defn derive-version [base item]
  (let [next-version (conj base item)]
    [base next-version]))

(let [[original derived] (derive-version [1 2 3] 4)]
  (println original) ; => [1 2 3]
  (println derived)) ; => [1 2 3 4]
