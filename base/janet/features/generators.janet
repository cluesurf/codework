(defn fibonacci []
  (coro
    (var current 0)
    (var following 1)
    (while true
      (yield current)
      (def next-value (+ current following))
      (set current following)
      (set following next-value))))

(def generator (fibonacci))
(def first-six (seq [_ :range [0 6]] (resume generator)))

(pp first-six) # @[0 1 1 2 3 5]
