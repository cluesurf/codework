;; ECL transpiles Common Lisp directly to readable C source files:
;;   ecl --eval '(compile-file "greet.lisp" :c-file t :h-file t)'
;; Parenscript transpiles Common Lisp forms directly to readable JavaScript:
;;   (ps:ps (defun greet (name) (+ "Hello, " name "!")))
(declaim (ftype (function (string) string) greet))

(defun greet (name)
  (concatenate 'string "Hello, " name "!"))

(format t "~S~%" (greet "Ada"))
