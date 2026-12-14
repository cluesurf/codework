;;; -*- lexical-binding: t; -*-

(defun find-negative (numbers)
  (catch 'found
    (mapc (lambda (n)
            (when (< n 0)
              (throw 'found n)))
          numbers)
    0))

(princ (format "%d\n" (find-negative '(4 -3 9))))
(princ (format "%d\n" (find-negative '(4 2 9))))
