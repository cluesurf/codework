(defn apply-twice [transform value]
  (transform (transform value)))

(print (apply-twice (fn [x] (+ x 3)) 4)) ; => 10
(print (apply-twice (fn [x] (* x 2)) 3)) ; => 12
