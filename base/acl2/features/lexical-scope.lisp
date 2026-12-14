(in-package "ACL2")

(defconst *base* 10)

(defun add-base (x)
  (declare (xargs :guard (integerp x)))
  (+ x *base*))

(defun call-with-local-base ()
  (let ((base 100))
    (declare (ignore base))
    (add-base 5)))

(defthm lexical-scope-uses-definition-base
  (equal (call-with-local-base) 15))
