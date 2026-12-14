;; hello-demo.asd (ASDF system manifest, built with (asdf:make :hello-demo))
;; (asdf:defsystem "hello-demo"
;;   :version "0.1.0"
;;   :serial t
;;   :components ((:file "main")))

(defpackage :hello-demo
  (:use :cl)
  (:export #:main))

(in-package :hello-demo)

(defun main ()
  (format t "hello-demo~%"))

(main)
