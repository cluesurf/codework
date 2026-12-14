; Arc compiles to Racket bytecode (.zo) executed on the Racket VM:
;   raco make hello.arc
;   racket -e '(load "as.scm") (aload "hello.arc")'
(def hello ()
  (prn "Hello, Ada!"))

(hello)
