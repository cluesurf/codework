(in-package "ACL2")

(defun unary-p (x)
  (if (consp x)
      (and (eq (car x) 'succ)
           (unary-p (cdr x)))
      (eq x 'zero)))

(defun add-unary (a b)
  (if (and (consp a) (eq (car a) 'succ))
      (cons 'succ (add-unary (cdr a) b))
      b))

(defthm add-zero-left
  (equal (add-unary 'zero a) a))

(defthm add-zero-right
  (implies (unary-p a)
           (equal (add-unary a 'zero) a)))

(defthm add-succ-right
  (implies (and (unary-p a) (unary-p b))
           (equal (add-unary a (cons 'succ b))
                  (cons 'succ (add-unary a b)))))

(defthm add-commutativity
  (implies (and (unary-p a) (unary-p b))
           (equal (add-unary a b)
                  (add-unary b a))))
