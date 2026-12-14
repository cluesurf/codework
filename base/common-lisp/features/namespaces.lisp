(defpackage :csv
  (:use :cl)
  (:shadow #:format)
  (:export #:format))

(defpackage :tsv
  (:use :cl)
  (:shadow #:format)
  (:export #:format))

(defun csv:format (fields)
  (cl:format nil "~{~A~^,~}" fields))

(defun tsv:format (fields)
  (with-output-to-string (out)
    (loop for (field . more) on fields
          do (write-string field out)
          when more do (write-char #\Tab out))))

(cl:format t "~S~%" (csv:format '("a" "b")))
(cl:format t "~S~%" (tsv:format '("a" "b")))
