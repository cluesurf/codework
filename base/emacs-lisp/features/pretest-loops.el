;;; -*- lexical-binding: t; -*-

(defun halvings (n)
  (let ((steps 0))
    (while (> n 1)
      (setq n (/ n 2)
            steps (1+ steps)))
    steps))

(princ (format "%d\n" (halvings 16)))
(princ (format "%d\n" (halvings 1)))
