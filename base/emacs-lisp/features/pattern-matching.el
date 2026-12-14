;;; -*- lexical-binding: t; -*-

(defun classify-score (score)
  (pcase score
    (100 "perfect")
    ((and s (guard (<= 80 s 99))) "strong")
    ((and s (guard (<= 60 s 79))) "passing")
    (_ "retry")))

(princ (format "%s %s %s %s\n"
               (classify-score 100)
               (classify-score 88)
               (classify-score 65)
               (classify-score 42)))
