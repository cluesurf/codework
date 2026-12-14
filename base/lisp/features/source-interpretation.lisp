; Execute source directly via the interpreter without a prior compile step:
; sbcl --script hello.lisp
(defparameter *target* "Ada")
(format t "Hello, ~a!~%" *target*)
