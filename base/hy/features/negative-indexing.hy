(defn tail-pair [items]
  #((get items -1) (get items -2)))

(setv numbers [10 20 30 40 50])
(setv pair (tail-pair numbers))
(assert (= pair #(50 40)))
(print pair) ; => (50, 40)
