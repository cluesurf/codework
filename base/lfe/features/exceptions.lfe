(defmodule exceptions
  (export (parse-positive 1) (safe-positive 1) (demo 0)))

(defun parse-positive (text)
  (let ((value (list_to_integer text)))
    (if (> value 0)
      value
      (throw 'non-positive))))

(defun safe-positive (text)
  (try
    (parse-positive text)
    (catch
      ((tuple 'throw 'non-positive _) 0)
      ((tuple 'error 'badarg _) 0))))

(defun demo ()
  (tuple (safe-positive "12")
         (safe-positive "-4")))
