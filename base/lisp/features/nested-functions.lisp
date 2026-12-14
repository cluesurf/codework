(defun hypotenuse (width height)
  (flet ((square (value)
           (* value value)))
    (sqrt (+ (square width) (square height)))))

(hypotenuse 3.0 4.0)
