(defn circle [radius]
  {:type :circle :radius radius})

(defn rectangle [width height]
  {:type :rectangle :width width :height height})

(defn area [shape]
  (case (:type shape)
    :circle (* Math/PI (:radius shape) (:radius shape))
    :rectangle (* (:width shape) (:height shape))))

(println (area (circle 2.0)))        ; => 12.566370614359172
(println (area (rectangle 3.0 4.0))) ; => 12.0
