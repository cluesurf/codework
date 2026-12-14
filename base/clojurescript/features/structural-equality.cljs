(defrecord Node [label children])

(let [left (->Node "a" [1 2])
      right (->Node "a" [1 2])]
  (assert (not (identical? left right)))
  (assert (= left right)))
