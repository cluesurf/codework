(in-package "ACL2")

(defun peano-add (x y)
  (if (and (consp x) (eq (car x) 's))
      (list 's (peano-add (cadr x) y))
      y))

;; Conditional rewrite rules instruct ACL2's built-in term rewriter.
(defthm peano-add-zero
  (equal (peano-add 'zero y) y)
  :rule-classes :rewrite)

(defthm peano-add-succ
  (equal (peano-add (list 's x) y)
         (list 's (peano-add x y)))
  :rule-classes :rewrite)

(defthm peano-normalization-samples
  (and (equal (peano-add '(s (s zero)) '(s zero)) '(s (s (s zero))))
       (equal (peano-add 'zero '(s zero)) '(s zero))))
