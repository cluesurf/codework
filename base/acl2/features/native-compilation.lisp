(in-package "ACL2")

;; Compile ACL2 functions to native machine code via the host Lisp
;; compiler and write a standalone executable image:
;;   (comp 'hello)
;;   (save-exec "hello" "Standalone native greeting"
;;              :init-forms '((hello state) (good-bye)))
(defun hello (state)
  (declare (xargs :stobjs state))
  (pprogn (princ$ "Hello, Ada!" *standard-co* state)
          (newline *standard-co* state)))
