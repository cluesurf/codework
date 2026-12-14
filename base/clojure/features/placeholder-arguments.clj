(def incrementer #(+ % 1))
(def difference #(- %1 %2))

(def incremented (vec (map incrementer [1 2 3])))
(def result (difference 10 4))

(println incremented) ; => [2 3 4]
(println result)      ; => 6
