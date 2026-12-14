;;; -*- lexical-binding: t; -*-

(defun compare-pair (x y)
  (pcase (list x y)
    ((and `(,a ,b) (guard (= a b))) "equal")
    ((and `(,a ,b) (guard (> a b))) "greater")
    ((and `(,a ,b) (guard (< a b))) "less")))

(princ (format "%s %s %s\n"
               (compare-pair 3 3)
               (compare-pair 5 2)
               (compare-pair 1 4)))
