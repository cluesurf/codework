(defn circle-area [radius]
  (* 3.141592653589793 radius radius))

(def positive-infinity (/ 1.0 0.0))
(def not-a-number (/ 0.0 0.0))

(print (circle-area 2.5))             # 19.634954084936208
(print (= positive-infinity math/inf)) # true
(print (nan? not-a-number))           # true
(print (not= not-a-number not-a-number)) # true
