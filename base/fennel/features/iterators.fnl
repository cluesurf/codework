(fn sequence-iterator [items]
  (var index 0)
  (fn []
    (set index (+ index 1))
    (. items index)))

(fn filter-iterator [predicate next-item]
  (fn []
    (var value (next-item))
    (while (and (not= value nil) (not (predicate value)))
      (set value (next-item)))
    value))

(fn map-iterator [transform next-item]
  (fn []
    (local value (next-item))
    (when (not= value nil)
      (transform value))))

(fn odd-square-sum [items]
  (local pipeline
    (map-iterator (fn [value] (* value value))
                  (filter-iterator (fn [value] (= (% value 2) 1))
                                   (sequence-iterator items))))
  (accumulate [total 0 value pipeline]
    (+ total value)))

(print (odd-square-sum [1 2 3 4 5]))
