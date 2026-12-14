(setv call-counter 0)

(defn next-slot []
  (global call-counter)
  (+= call-counter 1)
  1)

(defn bump-slot [counts get-index]
  (+= (get counts (get-index)) 5)
  counts)

(setv counts [10 20])
(bump-slot counts next-slot)
(print counts)       ; => [10, 25]
(print call-counter) ; => 1
