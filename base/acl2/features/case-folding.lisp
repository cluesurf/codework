(in-package "ACL2")

;; ACL2 uses the Common Lisp reader, which upcases unescaped symbols by
;; default so TotalCount, totalcount, and TOTALCOUNT name one binding.
(defun run-counter ()
  (let* ((TotalCount 0)
         (totalcount (+ TotalCount 1))
         (TOTALCOUNT (+ totalcount 1)))
    TOTALCOUNT))

(defthm run-counter-returns-two
  (equal (run-counter) 2))
