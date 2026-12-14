(def is-ready true)
(def has-error false)

(println (and is-ready (not has-error))) ; => true
(println (or (not is-ready) has-error))  ; => false
(println (or false (> 3 5)))             ; => false
(println (boolean? true))                ; => true
(println (boolean? 1))                   ; => false
