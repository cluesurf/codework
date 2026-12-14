(import math)

(defn circle-area [radius]
  (* 3.141592653589793 radius radius))

(setv infinity (float "inf"))
(setv not-a-number (float "nan"))

(print (circle-area 2.5)) ; => 19.634954084936208
(print infinity (math.isnan not-a-number) (!= not-a-number not-a-number))
