;; Uses the standard cl-algebraic-data-type library for tagged sum types.
(asdf:load-system :cl-algebraic-data-type)

(adt:defdata shape
  (circle real)
  (rectangle real real))

(defun area (shape)
  (adt:match shape shape
    ((circle radius) (* pi radius radius))
    ((rectangle width height) (* width height))))

(format t "~,5F~%" (area (circle 2.0d0)))
(format t "~,1F~%" (area (rectangle 3.0d0 4.0d0)))
