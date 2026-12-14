(in-package "ACL2")

;; Standard ACL2 interactive REPL session:
;;   ACL2 !>(defconst *x* 21)
;;   *X*
;;   ACL2 !>(* *x* 2)
;;   42
(defconst *x* 21)

(defthm repl-expression-value
  (equal (* *x* 2) 42))
