(defmodule result-types
  (export (parse-port 1) (demo 0)))

;; LFE models result types idiomatically with #(ok value) / #(error reason) tuples.
(defun parse-port (text)
  (try
    (let ((port (list_to_integer text)))
      (if (andalso (>= port 1) (=< port 65535))
        (tuple 'ok port)
        (tuple 'error "out of range")))
    (catch
      ((tuple 'error 'badarg _)
       (tuple 'error "invalid port")))))

(defun demo ()
  (list (parse-port "8080")
        (parse-port "0")
        (parse-port "abc")))
