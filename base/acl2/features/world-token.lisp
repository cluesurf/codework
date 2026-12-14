(in-package "ACL2")

;; ACL2 threads the unique world token `state` linearly through all I/O.
;; Duplicating or dropping `state` is rejected statically by stobj rules.
(defun greet-world (state)
  (declare (xargs :stobjs state))
  (pprogn (princ$ "hello" *standard-co* state)
          (newline *standard-co* state)))
