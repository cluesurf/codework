(in-package "ACL2")

;; Every ACL2 function without a stobj or state parameter is statically
;; pure: calling I/O primitives such as princ$ without threading state
;; is rejected at definition admission time.
(defun square-sum (a b)
  (declare (xargs :guard (and (integerp a) (integerp b))))
  (+ (* a a) (* b b)))

(defthm square-sum-referentially-transparent
  (and (equal (square-sum 3 4) 25)
       (equal (square-sum x y) (square-sum x y))))
