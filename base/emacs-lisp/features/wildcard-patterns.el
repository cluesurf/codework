;;; -*- lexical-binding: t; -*-

(defun middle (triple)
  (pcase triple
    (`(,_ ,y ,_) y)))

(princ (format "%S\n" (middle '(1 42 9))))
(princ (format "%S\n" (middle '("a" "b" "c"))))
