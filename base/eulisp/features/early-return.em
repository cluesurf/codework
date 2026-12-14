(defmodule early-return
  (syntax (syntax-0)
   import (level-0)
   export (first-even))

  (defun first-even (nums)
    (let/cc return
      (do (lambda (n)
            (when (= (rem n 2) 0)
              (return n)))
          nums)
      -1))

  (print (first-even '(1 3 8 10))))
