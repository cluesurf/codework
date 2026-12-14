;; Ratios stay reduced in lowest terms with exact numerator and denominator.
(let ((sum     (+ 1/3 1/6))
      (product (* 2/3 9/4)))
  (format t "sum:     ~A (num=~A den=~A)~%" sum (numerator sum) (denominator sum))
  (format t "product: ~A (num=~A den=~A)~%" product (numerator product) (denominator product))
  (format t "exact:   ~A~%" (and (= sum 1/2) (= product 3/2))))
