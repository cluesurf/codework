;;; -*- lexical-binding: t; -*-

(defvar scale 2
  "Dynamically scoped multiplier.")

(defun scaled (value)
  (* value scale))

(defun with-scale-ten (value)
  (let ((scale 10))
    (scaled value)))

(princ (format "top-level=%d\n" (scaled 4)))
(princ (format "rebound=%d\n" (with-scale-ten 4)))
