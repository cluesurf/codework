(defmodule exceptions
  (syntax (syntax-0)
   import (level-0)
   export (parse-positive safe-parse))

  (defcondition <invalid-positive> <condition> ())

  (defun parse-positive (text)
    (let ((value (convert text <integer>)))
      (if (<= value 0)
          (signal (make <invalid-positive>) ())
          value)))

  (defun safe-parse (text)
    (let/cc escape
      (with-handler (lambda (cond resume) (escape 0))
        (parse-positive text))))

  (print (list (safe-parse "-4") (safe-parse "12"))))
