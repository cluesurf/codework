(in-package "ACL2")

(defun build-scaled-expr (scale)
  `(* ,scale x))

(defmacro eval-with-x (x-val form)
  `(let ((x ,x-val))
     ,form))

(defthm quasiquotation-check
  (and (equal (build-scaled-expr 3) '(* 3 x))
       (equal (eval-with-x 5 (* 3 x)) 15)))
