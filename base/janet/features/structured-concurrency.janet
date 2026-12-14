(defn scoped-sum []
  (def [left right]
    (ev/gather
      (* 2 21)
      (+ 1 1)))
  (+ left right))

(print (scoped-sum)) # 44
