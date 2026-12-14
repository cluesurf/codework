(in-package "ACL2")

(defun build-reachable-chain ()
  (list "head" (list "middle" (list "tail" nil))))

(defun build-orphan-graph ()
  '((orphan-a . orphan-b)
    (orphan-b . orphan-a)))

;; Host Lisp tracing GC reclaims unreachable structures when (gc$) runs
;; while preserving the reachable chain referenced by `head`.
(defun inspect-after-gc ()
  (let ((head (build-reachable-chain)))
    (let ((orphans (build-orphan-graph)))
      (declare (ignore orphans))
      (prog2$ (gc$)
              (car (cadr (cadr head)))))))

(defthm reachable-tail-survives
  (equal (inspect-after-gc) "tail"))
