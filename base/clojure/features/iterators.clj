(defn odd-square-sum [nums]
  (transduce
    (comp (filter odd?)
          (map #(* % %)))
    +
    0
    nums))

(println (odd-square-sum [1 2 3 4 5])) ; => 35
