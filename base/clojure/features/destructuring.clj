(defrecord Point [x y])

(let [{:keys [x y]} (->Point 3 4)
      [person-name score] ["Ada" 42]]
  (println [x y])              ; => [3 4]
  (println [person-name score])) ; => [Ada 42]
