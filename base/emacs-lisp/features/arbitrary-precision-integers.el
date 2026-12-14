;;; -*- lexical-binding: t; -*-

(defun factorial (n)
  (let ((accumulator 1)
        (index 2))
    (while (<= index n)
      (setq accumulator (* accumulator index)
            index (1+ index)))
    accumulator))

(princ (format "2^100=%d\n" (expt 2 100)))
(princ (format "30!=%d\n" (factorial 30)))
