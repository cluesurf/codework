(def half (+ 1/3 1/6))
(def three-halves (* 2/3 9/4))

(println half)          ; => 1/2
(println three-halves)  ; => 3/2
(println (ratio? half)) ; => true
(println (= half 1/2))  ; => true
