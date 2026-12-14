;; FLET defines a local named helper hidden from outer scopes.
(defun hypotenuse (width height)
  (flet ((square (value)
           (* value value)))
    (sqrt (+ (square width) (square height)))))

(format t "~,1F~%" (hypotenuse 3.0 4.0))
(format t "~,1F~%" (hypotenuse 5.0 12.0))
