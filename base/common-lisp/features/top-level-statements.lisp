;; Top-level forms evaluate sequentially without any main function wrapper.
(defparameter *width* 6)
(defparameter *height* 7)
(defparameter *total* (* *width* *height*))

(format t "~A~%" *total*)
