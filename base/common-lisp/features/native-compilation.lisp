;; Compile directly into a standalone native machine-code executable with SBCL:
;;   sbcl --load hello.lisp --eval '(sb-ext:save-lisp-and-die "hello" :toplevel #'''main :executable t)'
;; Run: ./hello -> Hello, Ada!
(defun main ()
  (format t "Hello, Ada!~%"))

(compile 'main)
(main)
