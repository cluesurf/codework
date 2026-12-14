;; Uses trivial-package-local-nicknames to alias colliding package exports cleanly.
(asdf:load-system :trivial-package-local-nicknames)

(defpackage :json-parser (:use :cl) (:export #:parse))
(defpackage :toml-parser (:use :cl) (:export #:parse))

(defun json-parser:parse (text) (declare (ignore text)) "json_ok")
(defun toml-parser:parse (text) (declare (ignore text)) "toml_ok")

(defpackage :app (:use :cl))
(trivial-package-local-nicknames:add-package-local-nickname :jp :json-parser :app)
(trivial-package-local-nicknames:add-package-local-nickname :tp :toml-parser :app)

(in-package :app)
(format t "~S~%" (jp:parse "{}"))
(format t "~S~%" (tp:parse "a = 1"))
