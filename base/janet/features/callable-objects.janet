# Closures act as stateful callable objects, while tables and structs are
# directly callable for key lookup (and C abstract types support `.call`).
(defn make-linear-scale [factor offset]
  (fn [input]
    (+ (* factor input) offset)))

(def scale (make-linear-scale 3 2))
(def parameters {:factor 3 :offset 2})

(print (scale 5))           # 17
(print (scale 0))           # 2
(print (parameters :factor)) # 3
