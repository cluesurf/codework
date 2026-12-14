(defn split-head [items]
  (let [[head & tail] items]
    {:head head :tail tail}))

(pp (split-head [10 20 30 40])) # {:head 10 :tail (20 30 40)}
(pp (split-head [7]))           # {:head 7 :tail ()}
