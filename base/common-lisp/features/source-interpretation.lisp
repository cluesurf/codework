;; Run plain source directly via the interpreter with zero compiled artifacts:
;;   clisp hello.lisp
;;   sbcl --script hello.lisp
(defun hello ()
  (format t "Hello, Ada!~%"))

(hello)
