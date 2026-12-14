(def shifted (mapv #(+ %1 5) [10 20 30]))
(def product (reduce #(* %1 %2) [2 3 4]))
(def sorted-pairs (vec (sort #(compare (first %1) (first %2))
                             [["b" 2] ["a" 1] ["c" 3]])))

(println shifted)      ; => [15 25 35]
(println product)      ; => 24
(println sorted-pairs) ; => [[a 1] [b 2] [c 3]]
