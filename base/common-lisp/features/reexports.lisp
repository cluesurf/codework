(defpackage :math-internal
  (:use :cl)
  (:export #:clamp))

(defun math-internal:clamp (x lo hi)
  (max lo (min hi x)))

(defpackage :prelude
  (:use :cl)
  (:import-from :math-internal #:clamp)
  (:export #:clamp))

(defpackage :app-main
  (:use :cl)
  (:import-from :prelude #:clamp))

(in-package :app-main)
(format t "~A~%" (clamp 15 0 10))
(format t "~A~%" (clamp -2 0 10))
