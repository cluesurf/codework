;;; -*- lexical-binding: t; -*-
(require 'seq)

(defun total-chars (words)
  (let ((total 0))
    (seq-doseq (word words)
      (setq total (+ total (length word))))
    total))

(princ (format "%d\n" (total-chars ["ant" "bear" "cat"])))
(princ (format "%d\n" (total-chars [])))
