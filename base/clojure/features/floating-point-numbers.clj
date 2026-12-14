(defn circle-area [radius]
  (* 3.141592653589793 radius radius))

(def pos-inf (/ 1.0 0.0))
(def not-a-number (/ 0.0 0.0))

(println (circle-area 2.5))             ; => 19.634954084936208
(println pos-inf)                       ; => ##Inf
(println (Double/isNaN not-a-number))   ; => true
(println (= not-a-number not-a-number)) ; => false
