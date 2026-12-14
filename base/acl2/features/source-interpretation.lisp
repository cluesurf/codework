(in-package "ACL2")

;; Execute this plain source file directly in ACL2 without certifying
;; or writing any compiled artifacts to disk:
;;   acl2 < hello.lisp   or   (ld "hello.lisp")
(defun print-greeting (state)
  (declare (xargs :stobjs state))
  (pprogn (princ$ "Hello, Ada!" *standard-co* state)
          (newline *standard-co* state)))

(print-greeting state)
