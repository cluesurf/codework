(defn manhattan [{:keys [x y]}]
  (+ (abs x) (abs y)))

(def first-distance (manhattan {:x -3 :y 4}))
(def second-distance (manhattan {:x 0 :y 5}))

(println first-distance)  ; => 7
(println second-distance) ; => 5
