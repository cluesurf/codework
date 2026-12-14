(in-package "ACL2")

;; ACL2's theorem prover applies :rewrite rules repeatedly to a fixpoint;
;; here is the same fixpoint simplification as an executable function.
(defun simplify-once (expr)
  (case-match expr
    (('+ x 0) (simplify-once x))
    (('+ 0 x) (simplify-once x))
    (('+ a b) (list '+ (simplify-once a) (simplify-once b)))
    (& expr)))

(defun simplify-fixpoint (expr fuel)
  (declare (xargs :guard (natp fuel)))
  (if (zp fuel)
      expr
      (let ((next (simplify-once expr)))
        (if (equal next expr)
            expr
            (simplify-fixpoint next (- fuel 1))))))

(defthm fixpoint-simplification-samples
  (and (equal (simplify-fixpoint '(+ (+ (+ a 0) (+ 0 b)) 0) 10) '(+ a b))
       (equal (simplify-fixpoint '(+ 0 (+ 0 c)) 10) 'c)))
