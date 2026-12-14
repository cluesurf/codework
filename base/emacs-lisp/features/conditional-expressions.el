;;; -*- lexical-binding: t; -*-

(defun classify (temperature)
  (let ((tier (cond
               ((>= temperature 30) "hot")
               ((>= temperature 15) "mild")
               (t "cold"))))
    tier))

(princ (format "%s %s %s\n"
               (classify 32)
               (classify 20)
               (classify 5)))
