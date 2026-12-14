(def left 'ready)
(def right (symbol "ready"))
(def other 'paused)

(println (symbol? left)) ; => true
(println (= left right)) ; => true
(println (= left other)) ; => false
(println (name left))    ; => ready
