;;; -*- lexical-binding: t; -*-

(defun circle-area (radius)
  (* 3.141592653589793 radius radius))

(let ((infinity (/ 1.0 0.0))
      (nan (/ 0.0 0.0)))
  (princ (format "area=%.15f\n" (circle-area 2.5)))
  (princ (format "infinity=%S isnan=%S self-equal=%S\n"
                 infinity
                 (isnan nan)
                 (= nan nan))))
