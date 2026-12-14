(def circle-area (radius)
  (* 3.141592653589793 radius radius))

(prn (circle-area 2.5))
(with (inf (/ 1.0 0.0) nan (/ 0.0 0.0))
  (prn inf)
  (prn nan)
  (prn (is nan nan)))
