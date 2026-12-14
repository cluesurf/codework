(defn even-sum-pairs [xs ys]
  (vec (for [x xs
             y ys
             :when (even? (+ x y))]
         [x y])))

(println (even-sum-pairs [1 2 3] [10 20])) ; => [[2 10] [2 20]]
