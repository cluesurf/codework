;;; -*- lexical-binding: t; -*-
;; Interactive IELM session (M-x ielm):
;; ELISP> (defvar repl-x 21)
;; repl-x
;; ELISP> (* repl-x 2)
;; 42

(let ((inputs '("(defvar repl-x 21)" "(* repl-x 2)"))
      (result nil))
  (dolist (line inputs)
    (setq result (eval (car (read-from-string line)) t)))
  (princ (format "%d\n" result)))
