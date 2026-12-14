(defrecord Point [x y])

(let [{:keys [x y]} (->Point 3 4)
      [name score] ["Ada" 42]]
  (assert (= [x y name score] [3 4 "Ada" 42])))
