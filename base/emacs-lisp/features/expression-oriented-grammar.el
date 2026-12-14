;;; -*- lexical-binding: t; -*-

(defun parity (n)
  (let ((label (if (= (% n 2) 0) "even" "odd")))
    label))

(princ (format "%s\n" (parity 4)))
(princ (format "%s\n" (parity 7)))
