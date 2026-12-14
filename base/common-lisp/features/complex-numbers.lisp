;; #C(real imag) constructs first-class complex numbers for exact arithmetic.
(let* ((first   #C(3 4))
       (second  #C(1 -2))
       (sum     (+ first second))
       (product (* first second)))
  (format t "sum:       ~A (re=~A im=~A)~%" sum (realpart sum) (imagpart sum))
  (format t "product:   ~A~%" product)
  (format t "magnitude: ~,1F~%" (abs first)))
