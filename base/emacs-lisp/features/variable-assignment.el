;;; -*- lexical-binding: t; -*-

(defun run-score-updates ()
  (let ((score 10))
    (setq score (+ score 15))
    (setq score 40)
    score))

(princ (format "%d\n" (run-score-updates)))
