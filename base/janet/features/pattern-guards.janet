(defn compare-pair [pair]
  (match pair
    ([x y] (= x y)) "equal"
    ([x y] (> x y)) "greater"
    ([x y] (< x y)) "less"))

(print (compare-pair [3 3])) # equal
(print (compare-pair [5 2])) # greater
(print (compare-pair [1 4])) # less
