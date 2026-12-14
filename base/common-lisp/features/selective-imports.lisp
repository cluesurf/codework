(defpackage :stats
  (:use :cl)
  (:shadow #:min #:max #:abs)
  (:export #:min #:max #:abs))

(defun stats:min (a b) (if (< a b) a b))
(defun stats:max (a b) (if (> a b) a b))
(defun stats:abs (x)   (if (< x 0) (- x) x))

(defpackage :stats-user
  (:use)
  (:import-from :stats #:min #:max))

(in-package :stats-user)
(cl:format cl:t "min=~A max=~A~%" (min 3 7) (max 3 7))
(cl:format cl:t "abs imported: ~A~%" (cl:not (cl:null (cl:find-symbol "ABS" :stats-user))))
