;; FLOOR rounds toward negative infinity, whereas TRUNCATE rounds toward zero.
(defun floor-div (dividend divisor)
  (values (floor dividend divisor)))

(format t "floor(7, 2):     ~A~%" (floor-div 7 2))
(format t "floor(-7, 2):    ~A~%" (floor-div -7 2))
(format t "floor(-7, -2):   ~A~%" (floor-div -7 -2))
(format t "truncate(-7, 2): ~A~%" (values (truncate -7 2)))
