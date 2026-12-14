(deftype LinearScale [factor offset]
  clojure.lang.IFn
  (invoke [_ input]
    (+ (* factor input) offset))
  (applyTo [this args]
    (clojure.lang.AFn/applyToHelper this args)))

(def scale (->LinearScale 3 2))

(println (scale 5)) ; => 17
(println (scale 0)) ; => 2
