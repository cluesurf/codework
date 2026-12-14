(defn compute-scaled [a b c]
  (* (+ a b) c))

(def first-result (compute-scaled 3 4 5))
(def second-result (compute-scaled 2 6 3))

(println first-result)  ; => 35
(println second-result) ; => 24
