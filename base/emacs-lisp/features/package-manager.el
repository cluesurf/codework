;;; hello-demo.el --- Minimal package.el demo -*- lexical-binding: t; -*-

;; Version: 0.1.0
;; Package-Requires: ((emacs "29.1"))

;; Built-in package.el manifest (hello-demo-pkg.el):
;;   (define-package "hello-demo" "0.1.0" "Minimal demo" '((emacs "29.1")))
;; Install and byte-compile with:
;;   emacs --batch -f package-initialize --eval '(package-install-file "hello-demo.el")'

(defun hello-demo-greet ()
  "Print the package greeting."
  (princ "hello-demo\n"))

(provide 'hello-demo)
;;; hello-demo.el ends here
