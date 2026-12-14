(fn circle-area [radius]
  (* 3.141592653589793 radius radius))

(local infinity (/ 1.0 0.0))
(local not-a-number (/ 0.0 0.0))
(local is-nan (not= not-a-number not-a-number))

(print (circle-area 2.5))
(print infinity is-nan)
