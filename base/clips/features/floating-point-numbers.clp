; CLIPS floats are IEEE-754 64-bit doubles; division by zero raises [MATHFUNC1].
(deffunction circle-area (?radius)
  (* 3.141592653589793 ?radius ?radius))

(deffunction safe-div (?num ?den)
  (if (= ?den 0.0)
    then (if (= ?num 0.0) then NaN else Infinity)
    else (/ ?num ?den)))

(printout t (format nil "%.15f%n" (circle-area 2.5)))
(printout t (safe-div 1.0 0.0) crlf)
(printout t (safe-div 0.0 0.0) crlf)
