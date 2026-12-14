(defrecord Node [label children])

(def left (->Node "a" [1 2]))
(def right (->Node "a" [1 2]))
(def different (->Node "a" [1 3]))

(println (= left right))          ; => true
(println (identical? left right)) ; => false
(println (= left different))      ; => false
