(setv history [])

(defn trace-calls [target]
  (defn wrapper [value]
    (.append history value)
    (target value))
  wrapper)

(defn [trace-calls] triple [value]
  (* value 3))

(print (triple 4)) ; => 12
(print history)    ; => [4]
(print (triple 7)) ; => 21
(print history)    ; => [4, 7]
