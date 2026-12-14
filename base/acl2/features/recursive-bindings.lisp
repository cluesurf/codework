(in-package "ACL2")

;; Encapsulate scopes a local recursive helper while exporting the result.
(encapsulate
  ()
  (local
   (defun factorial (n)
     (declare (xargs :guard (natp n)))
     (if (zp n)
         1
         (* n (factorial (- n 1))))))

  (defconst *fact-5* (factorial 5))
  (defconst *fact-0* (factorial 0)))

(defthm recursive-binding-results
  (and (equal *fact-5* 120)
       (equal *fact-0* 1)))
