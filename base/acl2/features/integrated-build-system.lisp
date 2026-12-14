(in-package "ACL2")

;; ACL2's integrated cert.pl build system and certify-book / save-exec
;; resolve book dependencies, certify proofs, and emit executables:
;;   cert.pl greet-cli.lisp
;;   acl2 <<< '(include-book "greet-cli") (save-exec "greet-cli" "CLI")'
(defun greet-cli (state)
  (declare (xargs :stobjs state))
  (pprogn (princ$ "Hello from greet-cli!" *standard-co* state)
          (newline *standard-co* state)))
