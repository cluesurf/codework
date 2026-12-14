;; Build one self-contained executable with ECL static linking or SBCL:
;;   ecl --eval '(asdf:make-build :hello :type :program :move-here #P"./")'
;;   sbcl --load hello.lisp --eval '(sb-ext:save-lisp-and-die "hello" :toplevel #'''main :executable t :compression t)'
;; Run: ./hello -> Hello, Ada!
(defun main ()
  (format t "Hello, Ada!~%"))

(main)
