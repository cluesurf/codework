; Top-level forms execute in order without a main wrapper
(defparameter *total* (* 6 7))
(format t "~d~%" *total*)
(finish-output)
