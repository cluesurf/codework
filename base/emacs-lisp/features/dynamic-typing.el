;;; -*- lexical-binding: t; -*-

(defun dynamic-sequence ()
  (let ((slot 10))
    (let ((numeric-sum (+ slot 5)))
      (setq slot "ten")
      (list numeric-sum (length slot)))))

(princ (format "%S\n" (dynamic-sequence)))
