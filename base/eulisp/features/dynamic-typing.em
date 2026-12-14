(defmodule dynamic-typing
  (syntax (syntax-0)
   import (level-0))

  (defun run-dynamic ()
    (let ((slot 10))
      (let ((sum (+ slot 5)))
        (setq slot "ten")
        (list sum (size slot)))))

  (print (run-dynamic)))
