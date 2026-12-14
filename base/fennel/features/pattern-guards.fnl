(fn compare-pair [pair]
  (match pair
    (where [x y] (= x y)) "equal"
    (where [x y] (> x y)) "greater"
    (where [x y] (< x y)) "less"))

(print (compare-pair [3 3]))
(print (compare-pair [5 2]))
(print (compare-pair [1 4]))
